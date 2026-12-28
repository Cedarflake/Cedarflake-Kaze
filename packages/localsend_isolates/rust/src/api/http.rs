use crate::api::cancel::RsCancellationToken;
use crate::api::stream;
use crate::frb_generated::StreamSink;
use flutter_rust_bridge::frb;
pub use localsend::http::UploadRejection;
pub use localsend::http::client::{ClientError, LsHttpClientVersion};
pub use localsend::http::dto::{
    PrepareUploadRequestDto, PrepareUploadResponseDto, PrepareUploadResult, RegisterDto,
    RegisterResponseDto,
};
use localsend::model::discovery::ProtocolType;
use localsend::model::transfer::{FileContent, FileMetadata};
use localsend::util::error::ErrorChain;

pub struct RsHttpClient {
    inner: localsend::http::client::LsHttpClient,
}

/// Local selection metadata. Never added to an HTTP request.
pub struct RsClipboardSource {
    pub modified: Option<String>,
    pub cached_modified_ms: Option<i64>,
    pub identity: Option<String>,
}

/// Creates an HTTP client.
///
/// `expected_fingerprint` pins the peer to the certificate with that SHA-256
/// fingerprint (uppercase hex). It is enforced during the TLS handshake, so a
/// peer that does not present the expected certificate never receives the
/// request. Pass `None` only for discovery, where the peer is not known yet.
#[frb(sync)]
pub fn create_client(
    private_key: String,
    cert: String,
    version: LsHttpClientVersion,
    expected_fingerprint: Option<String>,
    timeout_ms: Option<u32>,
) -> Result<RsHttpClient, RsHttpClientError> {
    let inner = localsend::http::client::LsHttpClient::new(
        &private_key,
        &cert,
        version,
        expected_fingerprint,
        timeout_ms.map(|ms| std::time::Duration::from_millis(ms as u64)),
    )
    .map_err(RsHttpClientError::from)?;

    Ok(RsHttpClient { inner })
}

impl RsHttpClient {
    /// Read the advertised V2 identity without announcing this device. Use a
    /// pinned client for HTTPS. The deadline includes the response body.
    pub async fn probe_info(&self, protocol: ProtocolType, ip: &str, port: u16) -> Option<String> {
        let localsend::http::client::LsHttpClient::V2(client) = &self.inner else {
            return None;
        };
        tokio::time::timeout(
            std::time::Duration::from_secs(2),
            client.info(protocol, ip, port),
        )
        .await
        .ok()?
        .ok()
        .map(|info| info.fingerprint)
    }

    pub async fn register(
        &self,
        protocol: ProtocolType,
        ip: &str,
        port: u16,
        payload: RegisterDto,
    ) -> Result<ResultWithPublicKeyRegisterResponseDto, RsHttpClientError> {
        let response = self
            .inner
            .register(protocol, ip, port, payload)
            .await
            .map_err(RsHttpClientError::from)?;

        Ok(ResultWithPublicKeyRegisterResponseDto {
            public_key: response.public_key,
            cert_fingerprint: response.cert_fingerprint,
            body: response.body,
        })
    }

    pub async fn prepare_upload(
        &self,
        protocol: ProtocolType,
        ip: &str,
        port: u16,
        payload: PrepareUploadRequestDto,
        public_key: Option<String>,
        pin: Option<String>,
        cancel_token: &RsCancellationToken,
    ) -> Result<PrepareUploadResult, RsHttpClientError> {
        let response = self
            .inner
            .prepare_upload(
                protocol,
                ip,
                port,
                public_key,
                payload,
                pin.as_deref(),
                cancel_token.inner.clone(),
            )
            .await
            .map_err(RsHttpClientError::from)?;

        Ok(response)
    }

    /// Uploads a single file, emitting [RsUploadEvent]s on [sink].
    ///
    /// Failures are emitted as [RsUploadEvent::Failed] instead of being
    /// returned: flutter_rust_bridge discards the returned `Result` of
    /// functions taking a [StreamSink], so a returned error would become an
    /// uncaught async error killing the calling isolate.
    pub async fn upload(
        &self,
        sink: StreamSink<RsUploadEvent>,
        protocol: ProtocolType,
        ip: &str,
        port: u16,
        public_key: Option<String>,
        session_id: &str,
        file_id: &str,
        token: &str,
        binary: Option<stream::Dart2RustStreamReceiver>,
        path: Option<String>,
        file_descriptor: Option<i32>,
        clipboard_source: Option<RsClipboardSource>,
        content_length: u64,
        cancel_token: &RsCancellationToken,
    ) {
        let result = async {
            let content = match (
                resolve_file_content(binary, path, file_descriptor)?,
                clipboard_source,
            ) {
                (FileContent::Path(path), Some(source)) => {
                    tokio::select! {
                        biased;
                        _ = cancel_token.inner.cancelled() => return Err(RsHttpClientError::from(ClientError::Cancelled)),
                        checked = open_clipboard_source(&path, content_length, source) => checked?,
                    }
                }
                (other, _) => other,
            };
            let last_emit = std::cell::Cell::new(None::<std::time::Instant>);
            let progress_sink = sink.clone();
            let progress = move |sent| {
                let now = std::time::Instant::now();
                let is_final = sent >= content_length;
                if !is_final {
                    if let Some(last) = last_emit.get() {
                        if now.duration_since(last) < std::time::Duration::from_millis(20) {
                            return;
                        }
                    }
                }
                last_emit.set(Some(now));
                let progress = if content_length == 0 {
                    1.0
                } else {
                    (sent as f64 / content_length as f64).min(1.0)
                };
                let _ = progress_sink.add(RsUploadEvent::Progress { progress });
            };

            self.inner
                .upload(
                    protocol,
                    ip,
                    port,
                    public_key,
                    session_id,
                    file_id,
                    token,
                    content,
                    progress,
                    cancel_token.inner.clone(),
                )
                .await
                .map_err(RsHttpClientError::from)?;

            Ok(())
        }
        .await;

        let _ = sink.add(match result {
            Ok(()) => RsUploadEvent::Succeeded,
            Err(error) => RsUploadEvent::Failed { error },
        });
    }

    pub async fn cancel(
        &self,
        protocol: ProtocolType,
        ip: &str,
        port: u16,
        session_id: &str,
    ) -> Result<(), RsHttpClientError> {
        self.inner
            .cancel(protocol, ip, port, session_id)
            .await
            .map_err(RsHttpClientError::from)?;

        Ok(())
    }
}

// The worker may wait behind earlier files or reopen a source on a checksum
// retry. Only the handle checked here may supply the request body.
async fn open_clipboard_source(
    path: &std::path::Path,
    expected_size: u64,
    source: RsClipboardSource,
) -> Result<FileContent, RsHttpClientError> {
    let changed = || RsHttpClientError::ClipboardSourceChanged;
    let (file, meta, identity) = super::metadata::open_clipboard_file(path.to_owned())
        .await
        .ok_or_else(changed)?;
    if meta.len() != expected_size || (source.identity.is_some() && source.identity != identity) {
        return Err(changed());
    }
    if let Some(expected) = source.cached_modified_ms {
        // The Android provider timestamp belongs to the original document,
        // while a materialized local stream has its own modification time.
        let modified = meta.modified().map_err(|_| changed())?;
        let elapsed = modified
            .duration_since(std::time::UNIX_EPOCH)
            .map_err(|_| changed())?;
        if elapsed.as_millis() != expected as u128 {
            return Err(changed());
        }
    } else if let Some(modified) = source.modified {
        let original = FileMetadata {
            modified: Some(modified),
            accessed: None,
            kaze_clipboard: None,
        };
        if meta.modified().map_err(|_| changed())?
            != original.modified_time().ok_or_else(changed)?
        {
            return Err(changed());
        }
    }
    Ok(FileContent::Opened(tokio::fs::File::from_std(file)))
}

fn resolve_file_content(
    binary: Option<stream::Dart2RustStreamReceiver>,
    path: Option<String>,
    file_descriptor: Option<i32>,
) -> Result<localsend::model::transfer::FileContent, RsHttpClientError> {
    match (binary, path, file_descriptor) {
        (Some(binary), None, None) => Ok(localsend::model::transfer::FileContent::Stream(
            binary.receiver,
        )),
        (None, Some(path), None) => Ok(localsend::model::transfer::FileContent::Path(path.into())),
        (None, None, Some(file_descriptor)) => {
            #[cfg(target_os = "android")]
            {
                Ok(localsend::model::transfer::FileContent::Fd(file_descriptor))
            }
            #[cfg(not(target_os = "android"))]
            {
                let _ = file_descriptor;
                Err(RsHttpClientError::Other(
                    "File descriptors are only supported on Android".into(),
                ))
            }
        }
        _ => Err(RsHttpClientError::Other(
            "Exactly one upload content source must be provided".into(),
        )),
    }
}

/// An event emitted while a file is being uploaded by [RsHttpClient::upload].
#[derive(Clone)]
pub enum RsUploadEvent {
    /// The upload progress as a fraction (0.0 to 1.0). Throttled.
    Progress { progress: f64 },

    /// The upload failed. Always the last event of the stream.
    Failed { error: RsHttpClientError },

    /// The peer confirmed the upload. Sending all bytes alone is insufficient.
    Succeeded,
}

#[derive(Clone)]
pub enum RsHttpClientError {
    StatusCode {
        status: u16,
        message: Option<String>,
        upload_rejection: Option<UploadRejection>,
    },
    /// Rejected locally before submitting an upload request.
    ClipboardSourceChanged,

    /// The request got no response: the connection could not be established
    /// (refused, timed out, failed TLS handshake) or broke before the peer
    /// answered. Carries the reason, for display.
    Unreachable(String),

    /// Another error of the transport: the peer answered, but its response
    /// could not be read.
    Reqwest(String),
    Json(String),
    Io(String),
    Other(String),

    /// Parsed invalid response with a usable exact peer session ID. The
    /// independently bounded cancellation may not have been acknowledged.
    InvalidPrepareResponse {
        status: u16,
        remote_session_id: String,
        cancellation_acknowledged: bool,
    },
}

impl From<ClientError> for RsHttpClientError {
    fn from(e: ClientError) -> Self {
        // reqwest errors include the request URL, which may carry the PIN.
        let e = match e {
            ClientError::Reqwest(e) => ClientError::Reqwest(e.without_url()),
            e => e,
        };
        if e.is_unreachable() {
            return RsHttpClientError::Unreachable(ErrorChain(&e).to_string());
        }
        match e {
            ClientError::StatusCode(e) => RsHttpClientError::StatusCode {
                status: e.status,
                upload_rejection: e.upload_rejection(),
                message: e.message,
            },
            ClientError::InvalidPrepareResponse {
                status,
                remote_session_id,
                cancellation_acknowledged,
            } => RsHttpClientError::InvalidPrepareResponse {
                status,
                remote_session_id,
                cancellation_acknowledged,
            },
            ClientError::Reqwest(e) => RsHttpClientError::Reqwest(ErrorChain(&e).to_string()),
            ClientError::Json(e) => RsHttpClientError::Json(e.to_string()),
            ClientError::Io(e) => RsHttpClientError::Io(e.to_string()),
            ClientError::Other(e) => RsHttpClientError::Other(e.to_string()),
            ClientError::Cancelled => RsHttpClientError::Other("Upload cancelled".to_string()),
        }
    }
}

#[frb(mirror(UploadRejection))]
pub enum _UploadRejection {
    Capacity,
    CancelledByReceiver,
}

#[frb(mirror(LsHttpClientVersion))]
pub enum _LsHttpClientVersion {
    V2,
    V3,
}

#[frb(mirror(PrepareUploadResult))]
pub struct _PrepareUploadResult {
    pub status_code: u16,
    pub response: Option<PrepareUploadResponseDto>,
}

pub struct ResultWithPublicKeyRegisterResponseDto {
    pub public_key: Option<String>,

    /// The SHA-256 fingerprint (uppercase hex) of the peer certificate.
    /// Only available in HTTPS mode, where it is the peer's identity and
    /// overrules the fingerprint claimed in the body.
    pub cert_fingerprint: Option<String>,

    pub body: RegisterResponseDto,
}

#[cfg(test)]
mod tests {
    use super::*;

    #[tokio::test]
    async fn queued_clipboard_reads_use_only_the_verified_handle_and_recheck_retries() {
        use std::{
            fs,
            time::{Duration, UNIX_EPOCH},
        };
        use tokio::io::AsyncReadExt;

        let dir = std::env::temp_dir().join(format!("kaze-source-{}", uuid::Uuid::new_v4()));
        fs::create_dir(&dir).unwrap();
        let path = dir.join("queued.bin");
        let original = dir.join("opened.bin");
        let write = |bytes: &[u8], seconds: u64| {
            let mut file = fs::File::create_new(&path).unwrap();
            std::io::Write::write_all(&mut file, bytes).unwrap();
            file.set_modified(UNIX_EPOCH + Duration::from_secs(seconds))
                .unwrap();
        };
        write(b"one", 1672531200);
        let selected = crate::api::metadata::read_clipboard_metadata(path.to_str().unwrap().into())
            .await
            .unwrap();
        assert!(selected.identity.is_some());
        let stamp = || RsClipboardSource {
            modified: selected.modified.clone(),
            cached_modified_ms: None,
            identity: selected.identity.clone(),
        };
        let Ok(FileContent::Opened(mut file)) = open_clipboard_source(&path, 3, stamp()).await
        else {
            panic!("expected a validated source");
        };
        fs::rename(&path, &original).unwrap();
        write(b"two", 1672531200);
        let mut bytes = Vec::new();
        file.read_to_end(&mut bytes).await.unwrap();
        assert_eq!(bytes, b"one");
        drop(file);
        assert!(open_clipboard_source(&path, 3, stamp()).await.is_err());
        fs::File::options()
            .write(true)
            .open(&path)
            .unwrap()
            .set_modified(UNIX_EPOCH + Duration::from_secs(1672531300))
            .unwrap();
        let cache = || RsClipboardSource {
            cached_modified_ms: Some(1672531300000),
            identity: None,
            ..stamp()
        };
        assert!(open_clipboard_source(&path, 3, cache()).await.is_ok());
        assert!(open_clipboard_source(&path, 4, cache()).await.is_err());
        fs::remove_file(path).unwrap();
        fs::remove_file(original).unwrap();
        fs::remove_dir(dir).unwrap();
    }

    #[tokio::test]
    async fn error_does_not_expose_the_pin() {
        let cert = localsend::crypto::cert::generate_self_signed().unwrap();
        let client = create_client(
            cert.private_key_pem,
            cert.certificate_pem,
            LsHttpClientVersion::V2,
            Some(cert.fingerprint.clone()),
            None,
        )
        .unwrap_or_else(|_| panic!("failed to create client"));
        // Accept and immediately close the connection so the TLS handshake fails.
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let port = listener.local_addr().unwrap().port();
        let server = tokio::spawn(async move {
            let _ = listener.accept().await;
        });
        let payload = PrepareUploadRequestDto {
            info: RegisterDto {
                alias: "Test".into(),
                version: "2.1".into(),
                device_model: None,
                device_type: None,
                token: cert.fingerprint,
                port: 53317,
                protocol: ProtocolType::Https,
                has_web_interface: false,
            },
            files: Default::default(),
        };

        let result = tokio::time::timeout(
            std::time::Duration::from_secs(5),
            client.prepare_upload(
                ProtocolType::Https,
                "127.0.0.1",
                port,
                payload,
                None,
                Some("test-pin-112233".into()),
                &crate::api::cancel::create_cancellation_token(),
            ),
        )
        .await
        .expect("request must fail promptly");
        server.abort();

        let message = match result {
            Err(RsHttpClientError::Unreachable(message) | RsHttpClientError::Reqwest(message)) => {
                message
            }
            _ => panic!("expected a transport error"),
        };
        assert!(!message.contains("test-pin-112233"), "{message}");
        assert!(!message.contains("pin="), "{message}");
    }
}
