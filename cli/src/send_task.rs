use crate::app::AppEvent;
use crate::sanitize;
use crate::storage::Identity;
use crate::ui::Category;
use crate::util;
use bytes::Bytes;
use futures_util::StreamExt;
use localsend::discovery::StatefulDevice;
use localsend::http::client::ClientError;
use localsend::http::client::v2::LsHttpClientV2;
use localsend::http::dto_v2::PrepareUploadRequestDtoV2;
use localsend::model::discovery::ProtocolType;
use localsend::model::transfer::{complete_inline_message, FileContent, FileDto};
use localsend::reqwest;
use localsend::util::error::ErrorChain;
use std::collections::HashMap;
use std::path::PathBuf;
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::time::Instant;
use tokio::sync::mpsc;
use tokio_util::sync::CancellationToken;

/// Where the content of an outgoing file comes from.
pub enum FileSource {
    Path(PathBuf),
    Bytes(Bytes),
}

/// Cancellation state of a send, shared between the app and the send task.
#[derive(Clone)]
pub struct SendCancel {
    pub token: CancellationToken,

    /// Set (before triggering `token`) when the receiver requested the
    /// cancellation; only a local cancellation still has to notify the
    /// receiver.
    pub by_peer: Arc<AtomicBool>,
}

impl SendCancel {
    pub fn new() -> Self {
        Self {
            token: CancellationToken::new(),
            by_peer: Arc::new(AtomicBool::new(false)),
        }
    }
}

/// Sends the given files to a device: prepare-upload, then one upload request
/// per accepted file. Progress is reported through `progress` (cumulative
/// bytes over all files) and log lines through `events`. A message (a single
/// text file with a complete bounded preview) ends after prepare-upload, as the receiver
/// has nothing left to download.
///
/// Emits [AppEvent::SendDialed] once the first request shows whether the
/// device can be reached over the dialed channel.
/// Always ends by emitting [AppEvent::SendEnded] with the transfer result.
pub async fn run_send(
    identity: Arc<Identity>,
    device: StatefulDevice,
    files: HashMap<String, FileDto>,
    sources: HashMap<String, FileSource>,
    progress: Arc<AtomicU64>,
    cancel: SendCancel,
    events: mpsc::Sender<AppEvent>,
) {
    let success = send_inner(identity, device, files, sources, progress, cancel, &events).await;
    let _ = events.send(AppEvent::SendEnded { success }).await;
}

async fn send_inner(
    identity: Arc<Identity>,
    device: StatefulDevice,
    files: HashMap<String, FileDto>,
    mut sources: HashMap<String, FileSource>,
    progress: Arc<AtomicU64>,
    cancel: SendCancel,
    events: &mpsc::Sender<AppEvent>,
) -> bool {
    let alias = sanitize::single_line(&device.device.alias);
    let log = |text: String| {
        let events = events.clone();
        async move {
            let _ = events
                .send(AppEvent::Log {
                    category: Category::Send,
                    text,
                })
                .await;
        }
    };

    let dialed = device
        .get_best_channel()
        .and_then(|channel| Some((channel, channel.http()?)));
    let Some((channel, http)) = dialed else {
        log(format!("{alias}: No dialable address")).await;
        return false;
    };
    let protocol = match http.protocol {
        ProtocolType::Http => ProtocolType::Http,
        ProtocolType::Https => ProtocolType::Https,
    };
    let expected_fingerprint = match http.protocol {
        ProtocolType::Https => Some(device.device.fingerprint.clone()),
        ProtocolType::Http => None,
    };
    let client = match LsHttpClientV2::try_new(
        &identity.key_pem,
        &identity.cert_pem,
        expected_fingerprint,
        None,
    ) {
        Ok(client) => client,
        Err(err) => {
            log(format!("{alias}: Failed to create HTTP client: {err}")).await;
            return false;
        }
    };

    let offered = files.len();
    let is_message = complete_inline_message(&files).is_some();
    let payload = PrepareUploadRequestDtoV2 {
        info: identity.register_dto(),
        files: files.clone(),
    };
    let prepared = client
        .prepare_upload(
            protocol.clone(),
            &http.host,
            http.port,
            None,
            payload,
            None,
            cancel.token.clone(),
        )
        .await;

    // The first request tells whether the device can be dialed on the
    // channel; the discovery store ranks the device's channels by it.
    if let Some(result) = channel_outcome(&prepared) {
        let _ = events
            .send(AppEvent::SendDialed {
                fingerprint: device.device.fingerprint.clone(),
                channel: channel.clone(),
                result,
            })
            .await;
    }

    let prepared = match prepared {
        Ok(prepared) => prepared,
        Err(ClientError::Cancelled) => {
            log(format!("{alias}: Cancelled")).await;
            return false;
        }
        Err(ClientError::StatusCode(err)) => {
            let reason = match err.status {
                401 => "PIN required (not supported by the CLI)".to_string(),
                403 => "Declined".to_string(),
                409 => "Blocked by another session".to_string(),
                429 => "Too many requests".to_string(),
                status => format!(
                    "Request failed with status {status}{}",
                    err.message
                        .map(|message| format!(": {}", sanitize::single_line(&message)))
                        .unwrap_or_default()
                ),
            };
            log(format!("{alias}: {reason}")).await;
            return false;
        }
        Err(err) => {
            log(format!("{alias}: {err}")).await;
            return false;
        }
    };

    let Some(response) = prepared.response else {
        if is_message {
            log(format!("{alias}: Message sent")).await;
            return true;
        }
        log(format!("{alias}: all files were declined")).await;
        return false;
    };
    if prepared.status_code != 200
        || response.session_id.is_empty()
        || response.files.is_empty()
        || response
            .files
            .iter()
            .any(|(id, token)| !files.contains_key(id) || token.is_empty())
    {
        log(format!("{alias}: Invalid prepare-upload response")).await;
        return false;
    }

    let accepted_bytes: u64 = response
        .files
        .keys()
        .filter_map(|file_id| files.get(file_id))
        .map(|file| file.size)
        .sum();
    let _ = events
        .send(AppEvent::SendSessionStarted {
            session_id: response.session_id.clone(),
            accepted_bytes,
        })
        .await;
    if response.files.len() < offered {
        log(format!(
            "{alias}: receiver accepted {} of {offered} files",
            response.files.len()
        ))
        .await;
    }

    // Upload sequentially in a stable order.
    let mut file_ids: Vec<&String> = response.files.keys().collect();
    file_ids.sort_by_key(|file_id| &files[*file_id].file_name);

    let started = Instant::now();
    let mut sent_files = 0usize;
    let mut sent_bytes = 0u64;
    for file_id in file_ids {
        let token = &response.files[file_id];
        let file = &files[file_id];
        let content = match sources.remove(file_id.as_str()) {
            Some(FileSource::Path(path)) => FileContent::Path(path),
            Some(FileSource::Bytes(bytes)) => {
                let (tx, rx) = mpsc::channel(1);
                let _ = tx.try_send(bytes);
                FileContent::Stream(rx)
            }
            None => unreachable!("every offered file has a source"),
        };

        let body = {
            let progress = progress.clone();
            let base = sent_bytes;
            upload_body(content, move |bytes_of_file| {
                progress.store(base + bytes_of_file, Ordering::Relaxed);
            })
        };

        match client
            .upload(
                protocol.clone(),
                &http.host,
                http.port,
                None,
                &response.session_id,
                file_id,
                token,
                body,
                cancel.token.clone(),
            )
            .await
        {
            Ok(()) => {
                sent_files += 1;
                sent_bytes += file.size;
                progress.store(sent_bytes, Ordering::Relaxed);
            }
            Err(ClientError::Cancelled) => {
                if cancel.by_peer.load(Ordering::Relaxed) {
                    log(format!(
                        "{alias}: Cancelled by receiver ({sent_files} file(s) sent)"
                    ))
                    .await;
                } else {
                    // Cancelled locally: the receiver does not know yet.
                    let _ = client
                        .cancel(
                            protocol.clone(),
                            &http.host,
                            http.port,
                            &response.session_id,
                        )
                        .await;
                    log(format!("{alias}: Cancelled ({sent_files} file(s) sent)")).await;
                }
                return false;
            }
            Err(err) => {
                log(format!(
                    "{alias}: Failed to upload {}: {err}",
                    file.file_name
                ))
                .await;
                let _ = client
                    .cancel(
                        protocol.clone(),
                        &http.host,
                        http.port,
                        &response.session_id,
                    )
                    .await;
                return false;
            }
        }
    }

    if is_message && sent_files == 1 {
        log(format!("{alias}: Message sent")).await;
        return true;
    }
    log(format!(
        "{alias}: Sent {sent_files} file{} ({}, took {})",
        if sent_files == 1 { "" } else { "s" },
        util::format_bytes(sent_bytes),
        util::format_duration(started.elapsed()),
    ))
    .await;
    true
}

/// What the outcome of a request tells about the channel it was sent over:
/// `Ok` when the device answered, `Err` — with the reason, for display —
/// when it could not be reached. `None` when the outcome says nothing about
/// the channel.
///
/// A device that answers with an error status (declined, busy, PIN required)
/// was reached just as well as one that accepts.
fn channel_outcome<T>(result: &Result<T, ClientError>) -> Option<Result<(), String>> {
    match result {
        // The request got no response: the connection could not be
        // established (refused, timed out, failed TLS handshake) or broke.
        Err(err) if err.is_unreachable() => Some(Err(ErrorChain(err).to_string())),

        // Any other transport error means the response arrived, only its
        // body could not be read or parsed.
        Ok(_)
        | Err(
            ClientError::StatusCode(_)
            | ClientError::InvalidPrepareResponse { .. }
            | ClientError::Reqwest(_),
        ) => Some(Ok(())),

        // The user gave up waiting, which is not a failure of the channel;
        // the other errors are not errors of the transport. Whether the
        // device was reached cannot be told from them, so nothing is claimed
        // in either direction.
        Err(
            ClientError::Cancelled
            | ClientError::Json(_)
            | ClientError::Io(_)
            | ClientError::Other(_),
        ) => None,
    }
}

/// Builds a streaming request body from the file content, invoking `progress`
/// with the cumulative number of bytes of this file as chunks are sent.
fn upload_body(content: FileContent, progress: impl Fn(u64) + Send + 'static) -> reqwest::Body {
    let mut sent = 0u64;
    let stream = content.into_stream().map(move |chunk| {
        let chunk = chunk?;
        sent += chunk.len() as u64;
        progress(sent);
        Ok::<Bytes, anyhow::Error>(chunk)
    });
    reqwest::Body::wrap_stream(stream)
}

#[cfg(test)]
mod tests {
    use super::{FileSource, SendCancel, channel_outcome, run_send};
    use crate::app::AppEvent;
    use crate::storage::Identity;
    use bytes::Bytes;
    use localsend::discovery::{
        ChannelState, DeviceChannel, DiscoveredDevice, HttpChannel, Outbound, StatefulDevice,
    };
    use localsend::http::client::ClientError;
    use localsend::http::client::v2::LsHttpClientV2;
    use localsend::http::dto_v2::{
        PrepareUploadRequestDtoV2, PrepareUploadResultV2, RegisterDtoV2,
    };
    use localsend::model::discovery::ProtocolType;
    use localsend::model::transfer::FileDto;
    use std::collections::HashMap;
    use std::sync::Arc;
    use std::sync::atomic::{AtomicU64, Ordering};
    use std::time::{Duration, SystemTime};
    use tokio::io::{AsyncReadExt, AsyncWriteExt};
    use tokio::net::TcpListener;
    use tokio::sync::mpsc;
    use tokio_util::sync::CancellationToken;

    /// A device on a loopback port that reads one request and answers it
    /// with `response`, or closes the connection without an answer.
    async fn peer(response: Option<String>) -> u16 {
        let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
        let port = listener.local_addr().unwrap().port();
        tokio::spawn(async move {
            let (mut stream, _) = listener.accept().await.unwrap();
            let mut request = Vec::new();
            let mut buffer = [0u8; 1024];
            while !request.windows(4).any(|window| window == b"\r\n\r\n") {
                match stream.read(&mut buffer).await {
                    Ok(0) | Err(_) => return,
                    Ok(read) => request.extend_from_slice(&buffer[..read]),
                }
            }
            let Some(response) = response else {
                return;
            };
            let _ = stream.write_all(response.as_bytes()).await;
            let _ = stream.shutdown().await;

            // Closing with unread request bytes would reset the connection
            // before the client has read the response.
            while matches!(stream.read(&mut buffer).await, Ok(read) if read > 0) {}
        });
        port
    }

    fn synthetic_target(port: u16) -> (Arc<Identity>, StatefulDevice, DeviceChannel) {
        let cert = localsend::crypto::cert::generate_self_signed().unwrap();
        let identity = Arc::new(Identity {
            alias: "synthetic-cli".into(),
            port: 53317,
            cert_pem: cert.certificate_pem,
            key_pem: cert.private_key_pem,
            fingerprint: cert.fingerprint,
        });
        let channel = DeviceChannel::Http(HttpChannel {
            host: "127.0.0.1".into(),
            port,
            protocol: ProtocolType::Http,
        });
        let device = StatefulDevice {
            device: DiscoveredDevice {
                alias: "synthetic-peer".into(),
                version: "2.2".into(),
                device_model: None,
                device_type: None,
                fingerprint: "synthetic-http-peer".into(),
                channel: channel.clone(),
                download: false,
            },
            confirmed: true,
            verified: false,
            channels: HashMap::from([(
                channel.clone(),
                ChannelState {
                    outbound: Outbound::Reachable(SystemTime::now()),
                    inbound: None,
                },
            )]),
            logs: vec![],
        };
        (identity, device, channel)
    }

    /// A peer whose prepare response contains a usable remote identity but
    /// accepts a file we never offered. Observe the subsequent exact cancel.
    async fn malformed_prepare_peer(
        acknowledged: bool,
    ) -> (u16, tokio::task::JoinHandle<Vec<String>>) {
        let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
        let port = listener.local_addr().unwrap().port();
        let observed = tokio::spawn(async move {
            let mut requests = Vec::new();
            for attempt in 0..2 {
                let (mut stream, _) =
                    tokio::time::timeout(Duration::from_secs(5), listener.accept())
                        .await
                        .unwrap()
                        .unwrap();
                let mut request = Vec::new();
                let mut buffer = [0u8; 1024];
                loop {
                    if let Some(end) = request.windows(4).position(|part| part == b"\r\n\r\n") {
                        let headers = String::from_utf8_lossy(&request[..end]);
                        let length = headers
                            .lines()
                            .find_map(|line| {
                                let (name, value) = line.split_once(':')?;
                                name.eq_ignore_ascii_case("content-length")
                                    .then(|| value.trim().parse::<usize>().unwrap())
                            })
                            .unwrap_or(0);
                        if request.len() >= end + 4 + length {
                            requests.push(headers.lines().next().unwrap().to_string());
                            break;
                        }
                    }
                    let count =
                        tokio::time::timeout(Duration::from_secs(5), stream.read(&mut buffer))
                            .await
                            .unwrap()
                            .unwrap();
                    assert_ne!(count, 0, "peer request was not complete");
                    request.extend_from_slice(&buffer[..count]);
                }
                let response = if attempt == 0 {
                    let body = r#"{"sessionId":"known-remote-opaque","files":{"foreign":"token"}}"#;
                    format!(
                        "HTTP/1.1 200 OK\r\nconnection: close\r\ncontent-length: {}\r\n\r\n{body}",
                        body.len()
                    )
                } else {
                    let status = if acknowledged {
                        "200 OK"
                    } else {
                        "503 Service Unavailable"
                    };
                    format!("HTTP/1.1 {status}\r\nconnection: close\r\ncontent-length: 0\r\n\r\n")
                };
                stream.write_all(response.as_bytes()).await.unwrap();
                stream.shutdown().await.unwrap();
            }
            requests
        });
        (port, observed)
    }

    #[test]
    fn a_known_invalid_prepare_response_proves_reachability_only() {
        for cancellation_acknowledged in [true, false] {
            let result: Result<(), ClientError> = Err(ClientError::InvalidPrepareResponse {
                status: 200,
                remote_session_id: "known-remote-opaque".into(),
                cancellation_acknowledged,
            });
            assert_eq!(channel_outcome(&result), Some(Ok(())));
        }
    }

    #[tokio::test]
    async fn malformed_prepare_is_a_reached_peer_but_never_a_delivered_cli_transfer() {
        for acknowledged in [true, false] {
            let (port, requests) = malformed_prepare_peer(acknowledged).await;
            let (identity, device, channel) = synthetic_target(port);
            let files = HashMap::from([(
                "offered".into(),
                FileDto {
                    id: "offered".into(),
                    file_name: "fixture.bin".into(),
                    size: 1,
                    file_type: "application/octet-stream".into(),
                    sha256: None,
                    preview: None,
                    metadata: None,
                },
            )]);
            let sources = HashMap::from([(
                "offered".into(),
                FileSource::Bytes(Bytes::from_static(b"x")),
            )]);
            let progress = Arc::new(AtomicU64::new(0));
            let (events, mut observed) = mpsc::channel(8);
            tokio::time::timeout(
                Duration::from_secs(10),
                run_send(
                    identity,
                    device,
                    files,
                    sources,
                    progress.clone(),
                    SendCancel::new(),
                    events,
                ),
            )
            .await
            .expect("CLI send remained pending");
            let mut dialed = None;
            let mut ended = None;
            while let Some(event) = observed.recv().await {
                match event {
                    AppEvent::SendDialed {
                        channel: actual,
                        result,
                        ..
                    } => {
                        assert_eq!(actual, channel);
                        assert!(dialed.replace(result).is_none());
                    }
                    AppEvent::SendEnded { success } => assert!(ended.replace(success).is_none()),
                    AppEvent::SendSessionStarted { .. } => {
                        panic!("malformed response created an upload session")
                    }
                    _ => {}
                }
            }
            assert_eq!(dialed, Some(Ok(())));
            assert_eq!(ended, Some(false));
            assert_eq!(progress.load(Ordering::Relaxed), 0);
            let requests = requests.await.unwrap();
            assert_eq!(requests.len(), 2);
            assert!(requests[0].starts_with("POST /api/localsend/v2/prepare-upload "));
            assert!(requests[1].contains("/cancel?sessionId=known-remote-opaque"));
        }
    }

    #[tokio::test]
    async fn cli_204_is_success_only_for_a_complete_bounded_text_preview() {
        let oversized = "a".repeat(16 * 1024 + 1);
        let cases = [
            ("ordinary", "application/octet-stream", 3, None, false),
            (
                "non-text-preview",
                "application/octet-stream",
                3,
                Some("abc"),
                false,
            ),
            ("truncated", "text/plain", 4, Some("abc"), false),
            ("wrong UTF8 byte size", "text/plain", 2, Some("你好"), false),
            (
                "oversize preview",
                "text/plain",
                oversized.len() as u64,
                Some(oversized.as_str()),
                false,
            ),
            ("complete UTF8", "text/plain", 6, Some("你好"), true),
        ];
        let mut observed_results = Vec::new();
        let mut expected_results = Vec::new();
        for (label, kind, size, preview, expected) in cases {
            let port = peer(Some(
                "HTTP/1.1 204 No Content\r\nconnection: close\r\n\r\n".into(),
            ))
            .await;
            let (identity, device, _) = synthetic_target(port);
            let files = HashMap::from([(
                "offered".into(),
                FileDto {
                    id: "offered".into(),
                    file_name: "fixture.bin".into(),
                    size,
                    file_type: kind.into(),
                    sha256: None,
                    preview: preview.map(str::to_string),
                    metadata: None,
                },
            )]);
            let sources = HashMap::from([(
                "offered".into(),
                FileSource::Bytes(Bytes::from_static(b"fixture")),
            )]);
            let (events, mut observed) = mpsc::channel(8);
            let progress = Arc::new(AtomicU64::new(0));
            tokio::time::timeout(
                Duration::from_secs(5),
                run_send(
                    identity,
                    device,
                    files,
                    sources,
                    progress.clone(),
                    SendCancel::new(),
                    events,
                ),
            )
            .await
            .expect("CLI inline outcome hung");
            let mut ended = None;
            while let Some(event) = observed.recv().await {
                if let AppEvent::SendEnded { success } = event {
                    assert!(ended.replace(success).is_none());
                }
            }
            assert_eq!(progress.load(Ordering::Relaxed), 0);
            observed_results.push((label, ended.unwrap()));
            expected_results.push((label, expected));
        }
        assert_eq!(observed_results, expected_results);
    }

    /// A loopback port nobody listens on.
    async fn closed_port() -> u16 {
        let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
        listener.local_addr().unwrap().port()
    }

    /// The first request of a send, to the device on the loopback port.
    async fn prepare_upload(port: u16) -> Result<PrepareUploadResultV2, ClientError> {
        let payload = PrepareUploadRequestDtoV2 {
            info: RegisterDtoV2 {
                alias: "Cute Tomato".to_string(),
                version: "2.2".to_string(),
                device_model: None,
                device_type: None,
                fingerprint: "tomato".to_string(),
                port: 53317,
                protocol: ProtocolType::Http,
                download: false,
            },
            files: HashMap::new(),
        };
        LsHttpClientV2::try_new_without_cert()
            .unwrap()
            .prepare_upload(
                ProtocolType::Http,
                "127.0.0.1",
                port,
                None,
                payload,
                None,
                CancellationToken::new(),
            )
            .await
    }

    #[tokio::test]
    async fn an_accepting_device_was_reached() {
        let response = "HTTP/1.1 204 No Content\r\nconnection: close\r\n\r\n";
        let port = peer(Some(response.to_string())).await;

        let result = prepare_upload(port).await;

        assert!(result.is_ok());
        assert_eq!(channel_outcome(&result), Some(Ok(())));
    }

    #[tokio::test]
    async fn a_refusing_device_was_reached() {
        for status in ["401 Unauthorized", "403 Forbidden", "409 Conflict"] {
            let response =
                format!("HTTP/1.1 {status}\r\nconnection: close\r\ncontent-length: 0\r\n\r\n");
            let port = peer(Some(response)).await;

            let result = prepare_upload(port).await;

            assert!(
                matches!(result, Err(ClientError::StatusCode(_))),
                "{status} must be an error status"
            );
            assert_eq!(
                channel_outcome(&result),
                Some(Ok(())),
                "{status} must count as an answer"
            );
        }
    }

    #[tokio::test]
    async fn a_device_answering_garbage_was_reached() {
        let response = "HTTP/1.1 200 OK\r\nconnection: close\r\ncontent-length: 8\r\n\r\nnot json";
        let port = peer(Some(response.to_string())).await;

        let result = prepare_upload(port).await;

        assert!(matches!(
            &result,
            Err(ClientError::StatusCode(err))
                if err.status == 200 && err.message.as_deref() == Some("Invalid prepare-upload response")
        ));
        assert_eq!(channel_outcome(&result), Some(Ok(())));
    }

    #[tokio::test]
    async fn a_refused_connection_fails_the_channel_with_the_cause() {
        let result = prepare_upload(closed_port().await).await;

        let outermost = result.as_ref().err().unwrap().to_string();
        match channel_outcome(&result) {
            Some(Err(reason)) => assert!(
                reason.starts_with(&outermost) && reason.len() > outermost.len(),
                "the reason must carry the whole error chain, got: {reason}"
            ),
            outcome => panic!("expected a failure, got {outcome:?}"),
        }
    }

    #[tokio::test]
    async fn a_connection_closed_without_an_answer_fails_the_channel() {
        let port = peer(None).await;

        let result = prepare_upload(port).await;

        assert!(matches!(channel_outcome(&result), Some(Err(_))));
    }

    #[test]
    fn a_cancellation_says_nothing_about_the_channel() {
        let result: Result<(), ClientError> = Err(ClientError::Cancelled);

        assert_eq!(channel_outcome(&result), None);
    }

    #[test]
    fn an_error_outside_of_the_transport_says_nothing_about_the_channel() {
        let result: Result<(), ClientError> =
            Err(ClientError::Other(anyhow::anyhow!("Certificate not found")));
        assert_eq!(channel_outcome(&result), None);

        let result: Result<(), ClientError> =
            Err(ClientError::Io(std::io::ErrorKind::PermissionDenied.into()));
        assert_eq!(channel_outcome(&result), None);
    }
}
