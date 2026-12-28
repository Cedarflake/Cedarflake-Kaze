#![cfg(feature = "http")]

use bytes::Bytes;
use futures_util::StreamExt;
use localsend::crypto::cert::fingerprint_from_cert_der;
use localsend::crypto::hash::sha256_hex;
use localsend::http::client::{ClientError, LsHttpClient, LsHttpClientV2};
use localsend::http::dto_v2::{PrepareUploadRequestDtoV2, RegisterDtoV2};
use localsend::http::server::common::save::FileUploadTarget;
use localsend::http::server::v2::{PrepareUploadDecisionV2, ServerEventV2, SessionEndReasonV2};
use localsend::http::server::web::WebConfig;
use localsend::http::server::{ServerConfigV2, ServerHandle, start_loopback};
use localsend::http::state::ClientInfo;
use localsend::model::discovery::ProtocolType;
use localsend::model::transfer::{FileContent, FileDto, FileMetadata};
use std::collections::HashMap;
use std::path::PathBuf;
use std::sync::Arc;
use std::sync::atomic::{AtomicU64, Ordering};
use std::time::Duration;
use tokio::sync::{Mutex, mpsc, oneshot};
use tokio_stream::wrappers::ReceiverStream;
use tokio_util::sync::CancellationToken;

struct TestServer {
    port: u16,
    handle: ServerHandle,
    /// Uploaded file contents, mapped by file ID.
    received: Arc<Mutex<HashMap<String, Vec<u8>>>>,
    /// Ended sessions with their reasons.
    session_ends: Arc<Mutex<Vec<(String, SessionEndReasonV2)>>>,
    _stop_tx: oneshot::Sender<()>,
}

/// Starts a test server.
///
/// Uploads are received as a stream, or written by the server into `save_dir`
/// when given. Either way, the content ends up in [`TestServer::received`].
async fn start_test_server(
    pin: Option<String>,
    accept: bool,
    save_dir: Option<PathBuf>,
) -> TestServer {
    start_test_server_with_verification(pin, accept, save_dir, true).await
}

/// Like [start_test_server], but allows disabling the checksum verification.
async fn start_test_server_with_verification(
    pin: Option<String>,
    accept: bool,
    save_dir: Option<PathBuf>,
    verify_checksums: bool,
) -> TestServer {
    let _ = tracing_subscriber::fmt().with_test_writer().try_init();
    let received: Arc<Mutex<HashMap<String, Vec<u8>>>> = Arc::new(Mutex::new(HashMap::new()));
    let session_ends: Arc<Mutex<Vec<(String, SessionEndReasonV2)>>> =
        Arc::new(Mutex::new(Vec::new()));

    let (event_tx, mut event_rx) = mpsc::channel::<ServerEventV2>(16);

    tokio::spawn({
        let received = received.clone();
        let session_ends = session_ends.clone();
        async move {
            while let Some(event) = event_rx.recv().await {
                match event {
                    ServerEventV2::Register { .. } => {}
                    ServerEventV2::PrepareUpload {
                        files, decision_tx, ..
                    } => {
                        let decision = match accept {
                            true => {
                                PrepareUploadDecisionV2::Accept(files.keys().cloned().collect())
                            }
                            false => PrepareUploadDecisionV2::Decline,
                        };
                        let _ = decision_tx.send(decision);
                    }
                    ServerEventV2::FileUpload {
                        file_id, target_tx, ..
                    } => {
                        let received = received.clone();
                        match &save_dir {
                            None => {
                                let (binary_tx, mut binary_rx) = mpsc::channel(16);
                                let (result_tx, result_rx) = oneshot::channel();
                                let _ = target_tx.send(FileUploadTarget::Stream {
                                    binary_tx,
                                    result_rx,
                                });
                                tokio::spawn(async move {
                                    let mut bytes = Vec::new();
                                    while let Some(chunk) = binary_rx.recv().await {
                                        bytes.extend_from_slice(&chunk);
                                    }
                                    received.lock().await.insert(file_id, bytes);
                                    let _ = result_tx.send(Ok(()));
                                });
                            }
                            Some(dir) => {
                                let path = dir.join(&file_id);
                                let (result_tx, result_rx) = oneshot::channel();
                                let _ = target_tx.send(FileUploadTarget::Path {
                                    path: path.clone(),
                                    result_tx,
                                    progress_tx: None,
                                    publication_rx: None,
                                });
                                tokio::spawn(async move {
                                    if let Ok(Ok(())) = result_rx.await {
                                        let bytes = tokio::fs::read(&path).await.unwrap();
                                        received.lock().await.insert(file_id, bytes);
                                    }
                                });
                            }
                        }
                    }
                    ServerEventV2::SessionEnd { session_id, reason, .. } => {
                        session_ends.lock().await.push((session_id, reason));
                    }
                    ServerEventV2::PrepareUploadAborted { .. } => {}
                    ServerEventV2::CancelReceived { .. } => {}
                    ServerEventV2::ListenerFailed { .. } => {}
                }
            }
        }
    });

    let (stop_tx, stop_rx) = oneshot::channel::<()>();

    // Port 0 lets the OS pick a free port, avoiding collisions between tests.
    let handle = start_loopback(
        0,
        None, // plain HTTP
        ClientInfo {
            alias: "Test Server".to_string(),
            version: "2.2".to_string(),
            device_model: Some("Rust".to_string()),
            device_type: None,
            token: "server-fingerprint".to_string(),
        },
        None,
        Some(ServerConfigV2 {
            pin,
            verify_checksums,
            event_tx,
            receive_timeouts: Default::default(),
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .expect("Failed to start server");

    TestServer {
        port: handle.port(),
        handle,
        received,
        session_ends,
        _stop_tx: stop_tx,
    }
}

fn sender_info() -> RegisterDtoV2 {
    RegisterDtoV2 {
        alias: "Test Sender".to_string(),
        version: "2.2".to_string(),
        device_model: Some("Rust".to_string()),
        device_type: None,
        fingerprint: "sender-fingerprint".to_string(),
        port: 53317,
        protocol: ProtocolType::Http,
        download: false,
    }
}

fn file_dto(id: &str, name: &str, size: u64) -> FileDto {
    FileDto {
        id: id.to_string(),
        file_name: name.to_string(),
        size,
        file_type: "application/octet-stream".to_string(),
        sha256: None,
        preview: None,
        metadata: None,
    }
}

fn prepare_upload_request(files: &[FileDto]) -> PrepareUploadRequestDtoV2 {
    PrepareUploadRequestDtoV2 {
        info: sender_info(),
        files: files
            .iter()
            .map(|file| (file.id.clone(), file.clone()))
            .collect(),
    }
}

async fn upload_bytes(
    client: &LsHttpClientV2,
    port: u16,
    session_id: &str,
    file_id: &str,
    token: &str,
    bytes: &[u8],
) -> Result<(), ClientError> {
    let (tx, rx) = mpsc::channel::<Bytes>(4);
    let chunks: Vec<Vec<u8>> = bytes.chunks(1024).map(|chunk| chunk.to_vec()).collect();
    let sent = Arc::new(AtomicU64::new(0));
    tokio::spawn(async move {
        for chunk in chunks {
            if tx.send(Bytes::from(chunk)).await.is_err() {
                break;
            }
        }
    });

    // The caller now owns building the request body; track cumulative bytes
    // sent so the progress assertion below still holds.
    let progress = sent.clone();
    let body =
        localsend::reqwest::Body::wrap_stream(ReceiverStream::new(rx).map(move |chunk: Bytes| {
            progress.fetch_add(chunk.len() as u64, Ordering::Relaxed);
            Ok::<Bytes, std::io::Error>(chunk)
        }));
    let result = client
        .upload(
            ProtocolType::Http,
            "127.0.0.1",
            port,
            None,
            session_id,
            file_id,
            token,
            body,
            CancellationToken::new(),
        )
        .await;

    if result.is_ok() {
        assert_eq!(sent.load(Ordering::Relaxed), bytes.len() as u64);
    }

    result
}

fn assert_status(result: Result<impl Sized, ClientError>, expected_status: u16) {
    match result {
        Err(ClientError::StatusCode(err)) => assert_eq!(err.status, expected_status),
        Err(err) => panic!("Expected status code {expected_status}, got error: {err:?}"),
        Ok(_) => panic!("Expected status code {expected_status}, got success"),
    }
}

#[tokio::test]
async fn test_register_and_info() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let response = client
        .register(ProtocolType::Http, "127.0.0.1", server.port, sender_info())
        .await
        .unwrap();
    assert_eq!(response.body.alias, "Test Server");
    assert_eq!(response.body.fingerprint, "server-fingerprint");
    assert!(!response.body.download);

    let info = client
        .info(ProtocolType::Http, "127.0.0.1", server.port)
        .await
        .unwrap();
    assert_eq!(info.alias, "Test Server");
    assert_eq!(info.fingerprint, "server-fingerprint");
}

/// Old clients (v1.17 and earlier) probe unknown peers on the legacy v1 route.
#[tokio::test]
async fn test_info_on_legacy_v1_route() {
    let server = start_test_server(None, true, None).await;

    let body: serde_json::Value = reqwest::get(format!(
        "http://127.0.0.1:{}/api/localsend/v1/info",
        server.port
    ))
    .await
    .unwrap()
    .error_for_status()
    .unwrap()
    .json()
    .await
    .unwrap();

    assert_eq!(body["alias"], "Test Server");
    assert_eq!(body["fingerprint"], "server-fingerprint");
}

#[tokio::test]
async fn test_register_over_ipv6() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let response = client
        .register(ProtocolType::Http, "::1", server.port, sender_info())
        .await
        .unwrap();
    assert_eq!(response.body.alias, "Test Server");
}

#[tokio::test]
async fn test_full_upload_flow() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let file_a = file_dto("file-a", "a.bin", 100_000);
    let file_b = file_dto("file-b", "b.bin", 5);

    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file_a.clone(), file_b.clone()]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap();

    assert_eq!(result.status_code, 200);
    let response = result.response.unwrap();
    assert_eq!(response.files.len(), 2);

    let bytes_a: Vec<u8> = (0..100_000u32).map(|i| i as u8).collect();
    let bytes_b = b"hello".to_vec();

    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &bytes_a,
    )
    .await
    .unwrap();

    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-b",
        &response.files["file-b"],
        &bytes_b,
    )
    .await
    .unwrap();

    let received = server.received.lock().await;
    assert_eq!(received["file-a"], bytes_a);
    assert_eq!(received["file-b"], bytes_b);
    drop(received);

    // The session should have ended after all files were uploaded.
    tokio::time::sleep(Duration::from_millis(100)).await;
    let session_ends = server.session_ends.lock().await;
    assert_eq!(
        *session_ends,
        vec![(response.session_id.clone(), SessionEndReasonV2::Finished)]
    );

    // The session is gone, so uploading again is rejected.
    let result = upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        b"again",
    )
    .await;
    assert_status(result, 403);
}

/// Modified by Cedarflake for Kaze: check per-item dates across a mixed gallery share.
#[tokio::test]
async fn test_upload_applies_file_timestamps() {
    let save_dir = std::env::temp_dir().join(format!("localsend-test-{}", uuid::Uuid::new_v4()));
    tokio::fs::create_dir_all(&save_dir).await.unwrap();

    let server = start_test_server(None, true, Some(save_dir.clone())).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let bytes = vec![0xab; 512 * 1024 + 3];
    let mut files = Vec::new();
    for (id, date) in [
        ("photo.jpg", "2020-08-15T10:20:30.500Z"),
        ("screen.png", "2021-01-01T00:00:00.123Z"),
    ] {
        let mut file = file_dto(id, id, bytes.len() as u64);
        file.metadata = Some(FileMetadata {
            modified: Some(date.to_string()),
            accessed: None,
            kaze_clipboard: None,
        });
        files.push(file);
    }

    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&files),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    for (id, millis) in [
        ("photo.jpg", 1_597_486_830_500),
        ("screen.png", 1_609_459_200_123),
    ] {
        upload_bytes(
            &client,
            server.port,
            &response.session_id,
            id,
            &response.files[id],
            &bytes,
        )
        .await
        .unwrap();
        let path = save_dir.join(id);
        let modified = tokio::fs::metadata(&path)
            .await
            .unwrap()
            .modified()
            .unwrap();
        assert_eq!(
            modified,
            std::time::SystemTime::UNIX_EPOCH + Duration::from_millis(millis),
        );
        assert_eq!(tokio::fs::read(&path).await.unwrap(), bytes);
    }

    tokio::fs::remove_dir_all(&save_dir).await.unwrap();
}

#[tokio::test]
async fn test_upload_with_matching_sha256() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let bytes = b"hello".to_vec();
    let mut file = file_dto("file-a", "a.bin", bytes.len() as u64);
    file.sha256 = Some(sha256_hex(&bytes));

    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &bytes,
    )
    .await
    .unwrap();

    assert_eq!(server.received.lock().await["file-a"], bytes);
}

#[tokio::test]
async fn test_upload_with_mismatched_sha256() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let bytes = b"hello".to_vec();
    let mut file = file_dto("file-a", "a.bin", bytes.len() as u64);
    file.sha256 = Some(sha256_hex(b"something else"));

    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    let result = upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &bytes,
    )
    .await;
    assert_status(result, 422);
}

#[tokio::test]
async fn test_upload_mismatched_sha256_with_verification_disabled() {
    let server = start_test_server_with_verification(None, true, None, false).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let bytes = b"hello".to_vec();
    let mut file = file_dto("file-a", "a.bin", bytes.len() as u64);
    file.sha256 = Some(sha256_hex(b"something else"));

    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    // The mismatch goes unnoticed because the received bytes are not hashed.
    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &bytes,
    )
    .await
    .unwrap();

    assert_eq!(server.received.lock().await["file-a"], bytes);
}

#[tokio::test]
async fn test_upload_retry_after_mismatched_sha256() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let bytes = b"hello".to_vec();
    let corrupted = b"hellO".to_vec();
    let mut file = file_dto("file-a", "a.bin", bytes.len() as u64);
    file.sha256 = Some(sha256_hex(&bytes));

    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    // The first upload is rejected because of the checksum mismatch ...
    let result = upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &corrupted,
    )
    .await;
    assert_status(result, 422);

    // ... but a retry with the same token is accepted.
    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &bytes,
    )
    .await
    .unwrap();

    assert_eq!(server.received.lock().await["file-a"], bytes);

    tokio::time::sleep(Duration::from_millis(100)).await;
    let session_ends = server.session_ends.lock().await;
    assert_eq!(session_ends.len(), 1);
    assert_eq!(session_ends[0].0, response.session_id);
    assert!(matches!(session_ends[0].1, SessionEndReasonV2::Finished));
}

/// A retry writes to the same path as the failed attempt, so the receiver ends
/// up with exactly one file holding the correct content.
#[tokio::test]
async fn test_upload_retry_reuses_the_same_path() {
    let save_dir = std::env::temp_dir().join(format!("localsend-test-{}", uuid::Uuid::new_v4()));
    tokio::fs::create_dir_all(&save_dir).await.unwrap();

    let server = start_test_server(None, true, Some(save_dir.clone())).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let bytes: Vec<u8> = (0..50_000u32).map(|i| i as u8).collect();
    let mut corrupted = bytes.clone();
    *corrupted.last_mut().unwrap() ^= 0xff;
    let mut file = file_dto("file-a", "a.bin", bytes.len() as u64);
    file.sha256 = Some(sha256_hex(&bytes));

    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    let result = upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &corrupted,
    )
    .await;
    assert_status(result, 422);

    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &bytes,
    )
    .await
    .unwrap();

    // The corrupted attempt has been overwritten, not kept as a second file.
    let mut entries = tokio::fs::read_dir(&save_dir).await.unwrap();
    let mut file_names = Vec::new();
    while let Some(entry) = entries.next_entry().await.unwrap() {
        file_names.push(entry.file_name().to_string_lossy().to_string());
    }
    assert_eq!(file_names, vec!["file-a".to_string()]);
    assert_eq!(
        tokio::fs::read(save_dir.join("file-a")).await.unwrap(),
        bytes
    );

    tokio::fs::remove_dir_all(&save_dir).await.unwrap();
}

#[tokio::test]
async fn test_upload_mismatched_sha256_attempts_exhausted() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let bytes = b"hello".to_vec();
    let corrupted = b"hellO".to_vec();
    let mut file = file_dto("file-a", "a.bin", bytes.len() as u64);
    file.sha256 = Some(sha256_hex(&bytes));

    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    // Three attempts are allowed, each failing with a checksum mismatch.
    for _ in 0..3 {
        let result = upload_bytes(
            &client,
            server.port,
            &response.session_id,
            "file-a",
            &response.files["file-a"],
            &corrupted,
        )
        .await;
        assert_status(result, 422);
    }

    // The file is now failed and the session is over; further attempts are rejected.
    let result = upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &bytes,
    )
    .await;
    assert_status(result, 403);

    tokio::time::sleep(Duration::from_millis(100)).await;
    let session_ends = server.session_ends.lock().await;
    assert_eq!(session_ends.len(), 1);
}

#[tokio::test]
async fn test_upload_saved_to_path_by_server() {
    let save_dir = std::env::temp_dir().join(format!("localsend-test-{}", uuid::Uuid::new_v4()));
    tokio::fs::create_dir_all(&save_dir).await.unwrap();

    let server = start_test_server(None, true, Some(save_dir.clone())).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let file_a = file_dto("file-a", "a.bin", 100_000);
    let file_b = file_dto("file-b", "b.bin", 5);

    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file_a.clone(), file_b.clone()]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap();
    let response = result.response.unwrap();

    let bytes_a: Vec<u8> = (0..100_000u32).map(|i| i as u8).collect();
    let bytes_b = b"hello".to_vec();

    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        &bytes_a,
    )
    .await
    .unwrap();

    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-b",
        &response.files["file-b"],
        &bytes_b,
    )
    .await
    .unwrap();

    // The test harness reads the files back after the server reported the result.
    tokio::time::sleep(Duration::from_millis(100)).await;
    let received = server.received.lock().await;
    assert_eq!(received["file-a"], bytes_a);
    assert_eq!(received["file-b"], bytes_b);
    drop(received);

    let session_ends = server.session_ends.lock().await;
    assert_eq!(
        *session_ends,
        vec![(response.session_id.clone(), SessionEndReasonV2::Finished)]
    );

    let _ = tokio::fs::remove_dir_all(&save_dir).await;
}

/// A source file the sender cannot read must fail the upload instead of being
/// sent as an empty body.
///
/// The receiver creates the destination before the first byte arrives, so an
/// upload that silently ends without data leaves a 0-byte file behind while
/// the sender streamed a well-formed, complete-looking request.
#[tokio::test]
async fn test_upload_of_unreadable_file_fails_instead_of_sending_an_empty_body() {
    let save_dir = std::env::temp_dir().join(format!("localsend-test-{}", uuid::Uuid::new_v4()));
    tokio::fs::create_dir_all(&save_dir).await.unwrap();

    let server = start_test_server(None, true, Some(save_dir.clone())).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let file = file_dto("file-a", "a.bin", 5);
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap();
    let response = result.response.unwrap();

    // The source is gone by the time the upload starts, as an OS-managed
    // temporary copy of a picked file can be.
    let missing = save_dir.join("source-is-gone.bin");
    let result = LsHttpClient::V2(client)
        .upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            &response.session_id,
            "file-a",
            &response.files["file-a"],
            FileContent::Path(missing),
            |_| {},
            CancellationToken::new(),
        )
        .await;

    // The sender has to fail on its own. A status code here would mean the
    // empty body was sent and only the receiver objected, which is exactly the
    // behaviour this fixes - and it would still be an `Err`, so asserting
    // `is_err()` alone would not catch a regression.
    match result {
        Err(ClientError::StatusCode(err)) => panic!(
            "the empty body reached the receiver, which rejected it with {}; \
             the sender should have failed before sending anything",
            err.status
        ),
        Ok(()) => panic!("an unreadable source must not produce a successful upload"),
        Err(_) => {}
    }

    // The receiver must not have stored the file as completely received.
    tokio::time::sleep(Duration::from_millis(100)).await;
    assert!(!server.received.lock().await.contains_key("file-a"));

    let _ = tokio::fs::remove_dir_all(&save_dir).await;
}

#[tokio::test]
async fn test_upload_with_invalid_token() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let file = file_dto("file-a", "a.bin", 5);
    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    let result = upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        "wrong-token",
        b"hello",
    )
    .await;
    assert_status(result, 403);

    // The correct token still works afterwards.
    upload_bytes(
        &client,
        server.port,
        &response.session_id,
        "file-a",
        &response.files["file-a"],
        b"hello",
    )
    .await
    .unwrap();
}

#[tokio::test]
async fn test_upload_missing_parameters() {
    let server = start_test_server(None, true, None).await;

    let response = localsend::reqwest::Client::new()
        .post(format!(
            "http://127.0.0.1:{}/api/localsend/v2/upload?sessionId=abc",
            server.port
        ))
        .body("data")
        .send()
        .await
        .unwrap();
    assert_eq!(response.status().as_u16(), 400);
}

#[tokio::test]
async fn test_second_session_blocked_and_cancel() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let file = file_dto("file-a", "a.bin", 5);
    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file.clone()]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();

    // A second session is blocked while the first one is active.
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file.clone()]),
            None,
            CancellationToken::new(),
        )
        .await;
    assert_status(result, 409);

    client
        .cancel(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            &response.session_id,
        )
        .await
        .unwrap();

    tokio::time::sleep(Duration::from_millis(100)).await;
    let session_ends = server.session_ends.lock().await.clone();
    assert_eq!(
        session_ends,
        vec![(response.session_id.clone(), SessionEndReasonV2::Cancelled)]
    );

    // After cancelling, a new session can be created.
    client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap();
}

/// Foreign-address cancel notifications and forged session IDs cannot
/// retire another sender's accepted upload, even if the caller obtained
/// its opaque session ID. A cancel endpoint never accepts a filesystem path.
#[tokio::test]
async fn test_foreign_cancel_and_forged_token_cannot_retire_active_upload() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let session = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file_dto("owned", "owned.bin", 4)]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();
    let id = &session.session_id;
    let token = &session.files["owned"];
    // Same-address request with unrelated ID and actual ID from a different
    // address must not close the accepted receiver session.
    client
        .cancel(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            "forged-session",
        )
        .await
        .unwrap();
    client
        .cancel(ProtocolType::Http, "::1", server.port, id)
        .await
        .unwrap();
    assert!(server.session_ends.lock().await.is_empty());
    assert_status(
        client
            .upload(
                ProtocolType::Http,
                "::1",
                server.port,
                None,
                id,
                "owned",
                token,
                localsend::reqwest::Body::from("evil"),
                CancellationToken::new(),
            )
            .await,
        403,
    );
    assert_status(
        upload_bytes(&client, server.port, id, "owned", "forged-token", b"evil").await,
        403,
    );
    upload_bytes(&client, server.port, id, "owned", token, b"safe")
        .await
        .unwrap();
    tokio::time::timeout(Duration::from_secs(5), async {
        loop {
            if server.received.lock().await.get("owned").is_some() {
                break;
            }
            tokio::time::sleep(Duration::from_millis(10)).await;
        }
    })
    .await
    .unwrap();
    assert_eq!(server.received.lock().await.get("owned").unwrap(), b"safe");
}

/// No network route accepts an arbitrary local deletion target.
#[tokio::test]
async fn test_cancel_and_delete_requests_cannot_remove_unrelated_local_file() {
    let dir = std::env::temp_dir().join(format!("kaze-cancel-guard-{}", uuid::Uuid::new_v4()));
    tokio::fs::create_dir_all(&dir).await.unwrap();
    let victim = dir.join("unrelated-original.txt");
    tokio::fs::write(&victim, b"original").await.unwrap();
    let server = start_test_server(None, true, Some(dir.clone())).await;
    let client = localsend::reqwest::Client::builder()
        .no_proxy()
        .build()
        .unwrap();
    let path = victim.to_string_lossy();
    let base = format!("http://127.0.0.1:{}/api/localsend/v2", server.port);
    // An injected path parameter is not a deletion instruction.
    let query = form_urlencoded::Serializer::new(String::new())
        .append_pair("sessionId", "forged")
        .append_pair("path", path.as_ref())
        .finish();
    let res = client
        .post(format!("{base}/cancel?{query}"))
        .send()
        .await
        .unwrap();
    assert!(res.status().is_success());
    for route in ["cancel", "upload", "delete"] {
        let res = client
            .delete(format!("{base}/{route}?{query}"))
            .send()
            .await
            .unwrap();
        assert!(!res.status().is_success());
        assert_eq!(tokio::fs::read(&victim).await.unwrap(), b"original");
    }
    tokio::fs::remove_dir_all(&dir).await.unwrap();
}

/// Receiver cancellation must abort a request already writing bytes, even
/// when the sender never receives a reverse cancel notification.
#[tokio::test]
async fn test_receiver_cancel_interrupts_active_upload_without_sender_help() {
    let save_dir = std::env::temp_dir().join(format!("localsend-cancel-{}", uuid::Uuid::new_v4()));
    tokio::fs::create_dir_all(&save_dir).await.unwrap();
    let server = start_test_server(None, true, Some(save_dir.clone())).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let file = file_dto("cancel", "cancel.bin", 16 * 1024 * 1024);
    let queued = file_dto("queued", "queued.bin", 4);
    let session = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file, queued]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();
    let token = session.files["cancel"].clone();
    let session_id = session.session_id.clone();
    let port = server.port;
    let (tx, rx) = mpsc::channel::<Bytes>(4);
    let task = tokio::spawn(async move {
        let body = localsend::reqwest::Body::wrap_stream(
            ReceiverStream::new(rx).map(Ok::<_, std::io::Error>),
        );
        client
            .upload(
                ProtocolType::Http,
                "127.0.0.1",
                port,
                None,
                &session_id,
                "cancel",
                &token,
                body,
                CancellationToken::new(),
            )
            .await
    });
    // Feed some bytes, then keep the request body open. The sender does not
    // cancel and does not complete its body after the receiver cancels.
    tx.send(Bytes::from(vec![42u8; 2 * 1024 * 1024]))
        .await
        .unwrap();
    let path = save_dir.join("cancel");
    tokio::time::timeout(Duration::from_secs(8), async {
        loop {
            if tokio::fs::metadata(&path).await.is_ok_and(|m| m.len() > 0) {
                break;
            }
            tokio::time::sleep(Duration::from_millis(10)).await;
        }
    })
    .await
    .expect("upload did not reach disk");
    assert!(server.handle.cancel_v2_session(&session.session_id).await);
    let result = tokio::time::timeout(Duration::from_secs(8), task)
        .await
        .expect("receiver did not stop an active upload")
        .unwrap();
    match result {
        Err(ClientError::StatusCode(err)) => {
            assert_eq!(err.status, 410);
            assert_eq!(err.message.as_deref(), Some("Upload cancelled by receiver"));
            assert_eq!(
                err.upload_rejection(),
                Some(localsend::http::UploadRejection::CancelledByReceiver)
            );
        }
        other => panic!("expected receiver cancellation, got {other:?}"),
    }
    drop(tx);
    assert!(tokio::fs::metadata(&path).await.unwrap().len() < 16 * 1024 * 1024);
    assert!(!server.received.lock().await.contains_key("cancel"));
    assert!(server.session_ends.lock().await.is_empty());
    // The receiver is ready again immediately, with no old task blocking it.
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let next = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file_dto("next", "next.bin", 4)]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();
    // A queued upload with a valid token gets the cancel response even
    // after accepting the next session; a forged token remains forbidden.
    assert_status(
        upload_bytes(
            &client,
            server.port,
            &session.session_id,
            "queued",
            &session.files["queued"],
            b"late",
        )
        .await,
        410,
    );
    assert_status(
        upload_bytes(
            &client,
            server.port,
            &session.session_id,
            "queued",
            "wrong-token",
            b"late",
        )
        .await,
        403,
    );
    upload_bytes(
        &client,
        server.port,
        &next.session_id,
        "next",
        &next.files["next"],
        b"next",
    )
    .await
    .unwrap();
    tokio::fs::remove_dir_all(&save_dir).await.unwrap();
}

/// The sender aborts the prepare-upload request (drops the connection) while
/// the receiving application is still deciding. The application must be told
/// via [ServerEventV2::PrepareUploadAborted] and the session slot must be
/// freed so the next request is not blocked.
#[tokio::test]
async fn test_prepare_upload_aborted_by_sender_disconnect() {
    let _ = tracing_subscriber::fmt().with_test_writer().try_init();

    let (event_tx, mut event_rx) = mpsc::channel::<ServerEventV2>(16);
    let (aborted_tx, aborted_rx) = oneshot::channel::<String>();

    // Unlike the shared harness, this event loop does not answer the first
    // prepare-upload decision: the request stays pending like a real
    // application waiting for user input. Later requests are declined so the
    // test can verify the slot was freed without hanging.
    tokio::spawn(async move {
        let mut held_decision = None;
        let mut aborted_tx = Some(aborted_tx);
        while let Some(event) = event_rx.recv().await {
            match event {
                ServerEventV2::PrepareUpload { decision_tx, .. } => {
                    if held_decision.is_none() {
                        held_decision = Some(decision_tx);
                    } else {
                        let _ = decision_tx.send(PrepareUploadDecisionV2::Decline);
                    }
                }
                ServerEventV2::PrepareUploadAborted { session_id, .. } => {
                    if let Some(tx) = aborted_tx.take() {
                        let _ = tx.send(session_id);
                    }
                }
                _ => {}
            }
        }
    });

    let (stop_tx, stop_rx) = oneshot::channel::<()>();
    let handle = start_loopback(
        0,
        None, // plain HTTP
        ClientInfo {
            alias: "Test Server".to_string(),
            version: "2.2".to_string(),
            device_model: Some("Rust".to_string()),
            device_type: None,
            token: "server-fingerprint".to_string(),
        },
        None,
        Some(ServerConfigV2 {
            pin: None,
            verify_checksums: true,
            event_tx,
            receive_timeouts: Default::default(),
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .expect("Failed to start server");
    let port = handle.port();

    // Raw TCP so the connection can be closed mid-request.
    let body =
        serde_json::to_string(&prepare_upload_request(&[file_dto("file-a", "a.bin", 5)])).unwrap();
    let request = format!(
        "POST /api/localsend/v2/prepare-upload HTTP/1.1\r\nHost: 127.0.0.1:{port}\r\nContent-Type: application/json\r\nContent-Length: {}\r\n\r\n{body}",
        body.len()
    );
    let mut stream = tokio::net::TcpStream::connect(("127.0.0.1", port))
        .await
        .unwrap();
    tokio::io::AsyncWriteExt::write_all(&mut stream, request.as_bytes())
        .await
        .unwrap();

    // Give the server time to read the request and emit PrepareUpload,
    // then hang up without waiting for the response.
    tokio::time::sleep(Duration::from_millis(200)).await;
    drop(stream);

    tokio::time::timeout(Duration::from_secs(3), aborted_rx)
        .await
        .expect("PrepareUploadAborted was not emitted after the sender disconnected")
        .unwrap();

    // The pending slot must be free again for the next sender.
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            port,
            None,
            prepare_upload_request(&[file_dto("file-b", "b.bin", 5)]),
            None,
            CancellationToken::new(),
        )
        .await;
    // The event loop declines the second request; 409 would mean the
    // pending slot of the aborted request leaked.
    assert_status(result, 403);

    let _ = stop_tx.send(());
}

/// A released (Dart) sender cancels a pending prepare-upload with a
/// session-less `POST /cancel` while keeping the prepare-upload request open:
/// it does not know the session ID (that is part of the response it never
/// waits for) and does not abort the connection. The pending request must be
/// rejected, the application notified, and the slot freed.
#[tokio::test]
async fn test_prepare_upload_cancelled_by_session_less_cancel() {
    let _ = tracing_subscriber::fmt().with_test_writer().try_init();

    let (event_tx, mut event_rx) = mpsc::channel::<ServerEventV2>(16);
    let (aborted_tx, mut aborted_rx) = oneshot::channel::<String>();

    tokio::spawn(async move {
        let mut held_decision = None;
        let mut aborted_tx = Some(aborted_tx);
        while let Some(event) = event_rx.recv().await {
            match event {
                ServerEventV2::PrepareUpload { decision_tx, .. } => {
                    if held_decision.is_none() {
                        held_decision = Some(decision_tx);
                    } else {
                        let _ = decision_tx.send(PrepareUploadDecisionV2::Decline);
                    }
                }
                ServerEventV2::PrepareUploadAborted { session_id, .. } => {
                    if let Some(tx) = aborted_tx.take() {
                        let _ = tx.send(session_id);
                    }
                }
                _ => {}
            }
        }
    });

    let (stop_tx, stop_rx) = oneshot::channel::<()>();
    let handle = start_loopback(
        0,
        None, // plain HTTP
        ClientInfo {
            alias: "Test Server".to_string(),
            version: "2.2".to_string(),
            device_model: Some("Rust".to_string()),
            device_type: None,
            token: "server-fingerprint".to_string(),
        },
        None,
        Some(ServerConfigV2 {
            pin: None,
            verify_checksums: true,
            event_tx,
            receive_timeouts: Default::default(),
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .expect("Failed to start server");
    let port = handle.port();

    // The prepare-upload request stays open in the background, like the
    // released sender that fires the cancel without aborting it.
    let prepare_task = tokio::spawn(async move {
        let client = LsHttpClientV2::try_new_without_cert().unwrap();
        client
            .prepare_upload(
                ProtocolType::Http,
                "127.0.0.1",
                port,
                None,
                prepare_upload_request(&[file_dto("file-a", "a.bin", 5)]),
                None,
                CancellationToken::new(),
            )
            .await
    });
    tokio::time::sleep(Duration::from_millis(200)).await;

    let cancel_url = format!("http://127.0.0.1:{port}/api/localsend/v2/cancel");
    let cancel_client = localsend::reqwest::Client::new();

    // A cancel with a wrong session ID must not cancel the pending request.
    cancel_client
        .post(format!("{cancel_url}?sessionId=some-other-session"))
        .send()
        .await
        .unwrap();
    assert!(
        tokio::time::timeout(Duration::from_millis(300), &mut aborted_rx)
            .await
            .is_err(),
        "a cancel with a foreign session ID must not abort the pending request"
    );

    // The session-less cancel of the released sender.
    cancel_client.post(&cancel_url).send().await.unwrap();

    tokio::time::timeout(Duration::from_secs(3), aborted_rx)
        .await
        .expect("PrepareUploadAborted was not emitted after the session-less cancel")
        .unwrap();

    // The open prepare-upload request is answered with a rejection.
    let result = prepare_task.await.unwrap();
    assert_status(result, 403);

    // The pending slot must be free again for the next sender.
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            port,
            None,
            prepare_upload_request(&[file_dto("file-b", "b.bin", 5)]),
            None,
            CancellationToken::new(),
        )
        .await;
    assert_status(result, 403);

    let _ = stop_tx.send(());
}

/// Same as [test_prepare_upload_aborted_by_sender_disconnect], but over TLS
/// with mutual certificates - the transport every real LocalSend transfer
/// uses - and cancelled through the client's cancellation token, the way a
/// sender cancels while waiting for the receiver's decision.
#[tokio::test]
async fn test_prepare_upload_aborted_by_sender_disconnect_tls() {
    let _ = tracing_subscriber::fmt().with_test_writer().try_init();

    let server_key = rcgen::KeyPair::generate().unwrap();
    let server_cert = rcgen::CertificateParams::new(vec!["LocalSend User".to_string()])
        .unwrap()
        .self_signed(&server_key)
        .unwrap();
    let sender_key = rcgen::KeyPair::generate().unwrap();
    let sender_cert = rcgen::CertificateParams::new(vec!["LocalSend User".to_string()])
        .unwrap()
        .self_signed(&sender_key)
        .unwrap();

    let (event_tx, mut event_rx) = mpsc::channel::<ServerEventV2>(16);
    let (aborted_tx, aborted_rx) = oneshot::channel::<String>();

    tokio::spawn(async move {
        let mut held_decision = None;
        let mut aborted_tx = Some(aborted_tx);
        while let Some(event) = event_rx.recv().await {
            match event {
                ServerEventV2::PrepareUpload { decision_tx, .. } => {
                    if held_decision.is_none() {
                        held_decision = Some(decision_tx);
                    } else {
                        let _ = decision_tx.send(PrepareUploadDecisionV2::Decline);
                    }
                }
                ServerEventV2::PrepareUploadAborted { session_id, .. } => {
                    if let Some(tx) = aborted_tx.take() {
                        let _ = tx.send(session_id);
                    }
                }
                _ => {}
            }
        }
    });

    let (stop_tx, stop_rx) = oneshot::channel::<()>();
    let handle = start_loopback(
        0,
        Some(localsend::http::server::TlsConfig {
            cert: server_cert.pem(),
            private_key: server_key.serialize_pem(),
        }),
        ClientInfo {
            alias: "Test Server".to_string(),
            version: "2.2".to_string(),
            device_model: Some("Rust".to_string()),
            device_type: None,
            token: "server-fingerprint".to_string(),
        },
        None,
        Some(ServerConfigV2 {
            pin: None,
            verify_checksums: true,
            event_tx,
            receive_timeouts: Default::default(),
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .expect("Failed to start server");
    let port = handle.port();

    // The sender cancels while the server is still waiting for the
    // application's decision.
    let client =
        LsHttpClientV2::try_new(&sender_key.serialize_pem(), &sender_cert.pem(), None, None)
            .unwrap();
    // On TLS, the sender must claim the fingerprint of its certificate.
    let mut request = prepare_upload_request(&[file_dto("file-a", "a.bin", 5)]);
    request.info.fingerprint = fingerprint_from_cert_der(sender_cert.der());
    let cancel = CancellationToken::new();
    tokio::spawn({
        let cancel = cancel.clone();
        async move {
            tokio::time::sleep(Duration::from_millis(300)).await;
            cancel.cancel();
        }
    });
    let result = client
        .prepare_upload(
            ProtocolType::Https,
            "127.0.0.1",
            port,
            None,
            request,
            None,
            cancel,
        )
        .await;
    assert!(
        matches!(result, Err(ClientError::Cancelled)),
        "expected ClientError::Cancelled, got {:?}",
        result.err()
    );

    tokio::time::timeout(Duration::from_secs(3), aborted_rx)
        .await
        .expect("PrepareUploadAborted was not emitted after the sender disconnected (TLS)")
        .unwrap();

    // The pending slot must be free again for the next sender.
    let client =
        LsHttpClientV2::try_new(&sender_key.serialize_pem(), &sender_cert.pem(), None, None)
            .unwrap();
    let result = client
        .prepare_upload(
            ProtocolType::Https,
            "127.0.0.1",
            port,
            None,
            prepare_upload_request(&[file_dto("file-b", "b.bin", 5)]),
            None,
            CancellationToken::new(),
        )
        .await;
    assert_status(result, 403);

    let _ = stop_tx.send(());
}

#[tokio::test]
async fn test_prepare_upload_declined() {
    let server = start_test_server(None, false, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let file = file_dto("file-a", "a.bin", 5);
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file.clone()]),
            None,
            CancellationToken::new(),
        )
        .await;
    assert_status(result, 403);

    // A declined request must not block subsequent sessions.
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await;
    assert_status(result, 403);
}

/// macOS sends NFD names; the app must only ever see NFC (e.g. Korean as
/// precomposed syllables instead of separate jamo).
#[tokio::test]
async fn test_prepare_upload_normalizes_file_names_to_nfc() {
    let (event_tx, mut event_rx) = mpsc::channel::<ServerEventV2>(16);
    let (_stop_tx, stop_rx) = oneshot::channel::<()>();
    let handle = start_loopback(
        0,
        None,
        ClientInfo {
            alias: "Test Server".to_string(),
            version: "2.2".to_string(),
            device_model: None,
            device_type: None,
            token: "server-fingerprint".to_string(),
        },
        None,
        Some(ServerConfigV2 {
            pin: None,
            verify_checksums: true,
            event_tx,
            receive_timeouts: Default::default(),
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .expect("Failed to start server");

    // "오삐한테" as decomposed jamo, inside a folder.
    let nfd = "dir/\u{110B}\u{1169}\u{1108}\u{1175}\u{1112}\u{1161}\u{11AB}\u{1110}\u{1166}.txt";
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let request = client.prepare_upload(
        ProtocolType::Http,
        "127.0.0.1",
        handle.port(),
        None,
        prepare_upload_request(&[file_dto("file-a", nfd, 5)]),
        None,
        CancellationToken::new(),
    );

    let observe = async {
        loop {
            if let Some(ServerEventV2::PrepareUpload {
                files, decision_tx, ..
            }) = event_rx.recv().await
            {
                let _ = decision_tx.send(PrepareUploadDecisionV2::Decline);
                return files["file-a"].file_name.clone();
            }
        }
    };

    let (result, file_name) = tokio::join!(request, observe);
    assert_status(result, 403);
    assert_eq!(file_name, "dir/오삐한테.txt");
}

#[tokio::test]
async fn test_pin() {
    let server = start_test_server(Some("123456".to_string()), true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let file = file_dto("file-a", "a.bin", 5);

    // Missing PIN.
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file.clone()]),
            None,
            CancellationToken::new(),
        )
        .await;
    assert_status(result, 401);

    // Wrong PIN.
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file.clone()]),
            Some("000000"),
            CancellationToken::new(),
        )
        .await;
    assert_status(result, 401);

    // Correct PIN.
    client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            Some("123456"),
            CancellationToken::new(),
        )
        .await
        .unwrap();
}

#[tokio::test]
async fn test_pin_too_many_attempts() {
    let server = start_test_server(Some("123456".to_string()), true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();

    let file = file_dto("file-a", "a.bin", 5);

    for _ in 0..3 {
        let result = client
            .prepare_upload(
                ProtocolType::Http,
                "127.0.0.1",
                server.port,
                None,
                prepare_upload_request(&[file.clone()]),
                Some("000000"),
                CancellationToken::new(),
            )
            .await;
        assert_status(result, 401);
    }

    // Blocked even with the correct PIN.
    let result = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            Some("123456"),
            CancellationToken::new(),
        )
        .await;
    assert_status(result, 429);
}

/// Anyone on the network can send a request, so JSON bodies are buffered up to
/// a limit only.
#[tokio::test]
async fn test_oversized_json_body_is_refused() {
    let server = start_test_server(None, true, None).await;

    for route in ["v2/register", "v3/nonce"] {
        let url = format!("http://127.0.0.1:{}/api/localsend/{route}", server.port);

        // Invalid for both routes, but small enough to be parsed.
        let response = localsend::reqwest::Client::new()
            .post(&url)
            .body(format!(r#"{{"nonce":"{}"}}"#, "!".repeat(1024)))
            .send()
            .await
            .unwrap();
        assert_eq!(response.status().as_u16(), 400, "{route}");

        let response = localsend::reqwest::Client::new()
            .post(&url)
            .body(format!(r#"{{"nonce":"{}"}}"#, "!".repeat(64 * 1024)))
            .send()
            .await
            .unwrap();
        assert_eq!(response.status().as_u16(), 413, "{route}");
    }
}

/// A real HTTP server whose app publication acknowledgement can be delayed.
/// In these tests a validated file is a private work file until renamed.
struct PublicationTestServer {
    handle: ServerHandle,
    events: mpsc::Receiver<ServerEventV2>,
    client: localsend::reqwest::Client,
    _stop: oneshot::Sender<()>,
}

impl PublicationTestServer {
    async fn start() -> Self {
        let (event_tx, events) = mpsc::channel(16);
        let (stop, stop_rx) = oneshot::channel();
        let handle = start_loopback(
            0,
            None,
            ClientInfo {
                alias: "Receiver".into(),
                version: "2.2".into(),
                device_model: None,
                device_type: None,
                token: "receiver".into(),
            },
            None,
            Some(ServerConfigV2 {
                pin: None,
                verify_checksums: true,
                event_tx,
                receive_timeouts: Default::default(),
            }),
            WebConfig::default(),
            stop_rx,
        )
        .await
        .unwrap();
        Self {
            handle,
            events,
            client: localsend::reqwest::Client::new(),
            _stop: stop,
        }
    }

    fn url(&self, endpoint: &str) -> String {
        format!(
            "http://127.0.0.1:{}/api/localsend/v2/{endpoint}",
            self.handle.port()
        )
    }

    async fn prepare(
        &mut self,
        files: &[FileDto],
    ) -> localsend::http::dto_v2::PrepareUploadResponseDtoV2 {
        let request = self
            .client
            .post(self.url("prepare-upload"))
            .json(&prepare_upload_request(files))
            .send();
        tokio::pin!(request);
        let event = tokio::select! {
            res = &mut request => panic!("prepare returned before the application's decision: {res:?}"),
            event = self.events.recv() => event.unwrap(),
        };
        let ServerEventV2::PrepareUpload {
            files, decision_tx, ..
        } = event
        else {
            panic!("unexpected prepare event: {event:?}")
        };
        decision_tx
            .send(PrepareUploadDecisionV2::Accept(
                files.keys().cloned().collect(),
            ))
            .unwrap();
        let res = request.await.unwrap();
        assert_eq!(res.status().as_u16(), 200);
        res.json().await.unwrap()
    }

    async fn expect_busy(&self, files: &[FileDto]) {
        let res = self
            .client
            .post(self.url("prepare-upload"))
            .json(&prepare_upload_request(files))
            .send()
            .await
            .unwrap();
        assert_eq!(res.status().as_u16(), 409);
    }

    fn upload(
        &self,
        session: &str,
        file: &str,
        token: &str,
        body: &'static [u8],
    ) -> tokio::task::JoinHandle<u16> {
        let request = self
            .client
            .post(self.url(&format!(
                "upload?sessionId={session}&fileId={file}&token={token}"
            )))
            .body(body);
        tokio::spawn(async move { request.send().await.unwrap().status().as_u16() })
    }

    async fn grant(
        &mut self,
        expected_session: &str,
        expected_file: &str,
        path: PathBuf,
    ) -> (String, oneshot::Sender<Result<(), String>>) {
        let event = tokio::time::timeout(Duration::from_secs(5), self.events.recv())
            .await
            .unwrap()
            .unwrap();
        let ServerEventV2::FileUpload {
            session_id,
            file_id,
            attempt_id,
            target_tx,
            ..
        } = event
        else {
            panic!("unexpected upload event: {event:?}")
        };
        assert_eq!(session_id, expected_session);
        assert_eq!(file_id, expected_file);
        let (result_tx, result_rx) = oneshot::channel();
        let (publication_tx, publication_rx) = oneshot::channel();
        target_tx
            .send(FileUploadTarget::Path {
                path,
                result_tx,
                progress_tx: None,
                publication_rx: Some(publication_rx),
            })
            .unwrap();
        assert_eq!(
            tokio::time::timeout(Duration::from_secs(5), result_rx)
                .await
                .unwrap()
                .unwrap(),
            Ok(())
        );
        (attempt_id, publication_tx)
    }

    async fn end(&mut self, session: &str, reason: SessionEndReasonV2) {
        let event = tokio::time::timeout(Duration::from_secs(5), self.events.recv())
            .await
            .unwrap()
            .unwrap();
        assert!(
            matches!(event, ServerEventV2::SessionEnd { session_id, reason: got, .. } if session_id == session && got == reason)
        );
        assert!(self.events.try_recv().is_err());
    }
}

#[tokio::test]
async fn test_publication_grant_holds_slot_and_http_success_until_actual_ack_even_after_cancel() {
    let mut server = PublicationTestServer::start().await;
    let files = [
        file_dto("file-a", "a.bin", 5),
        file_dto("file-b", "b.bin", 5),
    ];
    let previous = server.prepare(&files).await;
    let mut upload = server.upload(
        &previous.session_id,
        "file-a",
        &previous.files["file-a"],
        b"hello",
    );
    let path = std::env::temp_dir().join(format!("kaze-publish-{}", uuid::Uuid::new_v4()));
    let published = path.with_extension("published");
    let (_, ack) = server
        .grant(&previous.session_id, "file-a", path.clone())
        .await;
    assert_eq!(tokio::fs::read(&path).await.unwrap(), b"hello");
    assert!(
        tokio::time::timeout(Duration::from_millis(30), &mut upload)
            .await
            .is_err(),
        "HTTP replied before publication"
    );
    server.expect_busy(&files).await;

    let cancel = server
        .client
        .post(server.url(&format!("cancel?sessionId={}", previous.session_id)))
        .send()
        .await
        .unwrap();
    assert_eq!(cancel.status().as_u16(), 200);
    assert!(
        server.events.try_recv().is_err(),
        "session ended while publication was granted"
    );
    assert_eq!(
        server
            .upload(
                &previous.session_id,
                "file-b",
                &previous.files["file-b"],
                b"hello"
            )
            .await
            .unwrap(),
        410
    );
    assert_eq!(
        server
            .upload(&previous.session_id, "file-b", "forged", b"hello")
            .await
            .unwrap(),
        403
    );
    server.expect_busy(&files).await;
    assert!(
        tokio::time::timeout(Duration::from_millis(30), &mut upload)
            .await
            .is_err()
    );

    // This is the actual publish operation, not just a successful writer.
    tokio::fs::rename(&path, &published).await.unwrap();
    ack.send(Ok(())).unwrap();
    assert_eq!(
        tokio::time::timeout(Duration::from_secs(5), upload)
            .await
            .unwrap()
            .unwrap(),
        200
    );
    server
        .end(&previous.session_id, SessionEndReasonV2::Cancelled)
        .await;
    assert_eq!(tokio::fs::read(&published).await.unwrap(), b"hello");
    let replacement = server.prepare(&files).await;
    assert_ne!(previous.session_id, replacement.session_id);
    tokio::fs::remove_file(published).await.unwrap();
}

#[tokio::test]
async fn test_publication_error_returns_http_failure_and_releases_slot_preserving_verified_work() {
    let mut server = PublicationTestServer::start().await;
    let files = [file_dto("file", "file.bin", 5)];
    let previous = server.prepare(&files).await;
    let mut upload = server.upload(
        &previous.session_id,
        "file",
        &previous.files["file"],
        b"hello",
    );
    let path = std::env::temp_dir().join(format!("kaze-publish-{}", uuid::Uuid::new_v4()));
    let (_, ack) = server
        .grant(&previous.session_id, "file", path.clone())
        .await;
    assert!(
        tokio::time::timeout(Duration::from_millis(30), &mut upload)
            .await
            .is_err()
    );
    ack.send(Err("destination publication failed".into()))
        .unwrap();
    assert_eq!(
        tokio::time::timeout(Duration::from_secs(5), upload)
            .await
            .unwrap()
            .unwrap(),
        500
    );
    server
        .end(&previous.session_id, SessionEndReasonV2::Finished)
        .await;
    assert_eq!(tokio::fs::read(&path).await.unwrap(), b"hello");
    server.prepare(&files).await;
    tokio::fs::remove_file(path).await.unwrap();
}

#[tokio::test]
async fn test_disconnected_http_handler_does_not_release_granted_publication() {
    let mut server = PublicationTestServer::start().await;
    let files = [file_dto("file", "file.bin", 5)];
    let previous = server.prepare(&files).await;
    let upload = server.upload(
        &previous.session_id,
        "file",
        &previous.files["file"],
        b"hello",
    );
    let path = std::env::temp_dir().join(format!("kaze-publish-{}", uuid::Uuid::new_v4()));
    let (_, ack) = server
        .grant(&previous.session_id, "file", path.clone())
        .await;
    upload.abort();
    assert!(upload.await.unwrap_err().is_cancelled());
    server.expect_busy(&files).await;
    assert!(server.events.try_recv().is_err());
    ack.send(Ok(())).unwrap();
    server
        .end(&previous.session_id, SessionEndReasonV2::Finished)
        .await;
    assert_eq!(tokio::fs::read(&path).await.unwrap(), b"hello");
    server.prepare(&files).await;
    tokio::fs::remove_file(path).await.unwrap();
}

#[tokio::test]
async fn test_zero_byte_body_reports_completion_for_publication_wait() {
    let server = start_test_server(None, true, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let file = file_dto("empty", "empty.bin", 0);
    let response = client
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            prepare_upload_request(&[file]),
            None,
            CancellationToken::new(),
        )
        .await
        .unwrap()
        .response
        .unwrap();
    let (tx, rx) = mpsc::channel(1);
    drop(tx);
    let calls = Arc::new(AtomicU64::new(0));
    let progress = calls.clone();
    LsHttpClient::V2(client)
        .upload(
            ProtocolType::Http,
            "127.0.0.1",
            server.port,
            None,
            &response.session_id,
            "empty",
            &response.files["empty"],
            FileContent::Stream(rx),
            move |sent| {
                assert_eq!(sent, 0);
                progress.fetch_add(1, Ordering::Relaxed);
            },
            CancellationToken::new(),
        )
        .await
        .unwrap();
    assert_eq!(calls.load(Ordering::Relaxed), 1);
    assert_eq!(server.received.lock().await["empty"], b"");
}

#[tokio::test]
async fn test_prepare_protocol_rejects_noncanonical_and_duplicate_file_ids() {
    let server = start_test_server(None, false, None).await;
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let file = file_dto("file-a", "a.bin", 5);
    for files in [
        HashMap::from([("wrong-key".to_string(), file.clone())]),
        HashMap::from([
            ("file-a".to_string(), file.clone()),
            ("duplicate".to_string(), file.clone()),
        ]),
        HashMap::from([("".to_string(), file_dto("", "blank.bin", 1))]),
    ] {
        let invalid = PrepareUploadRequestDtoV2 {
            info: sender_info(),
            files,
        };
        assert_status(
            client
                .prepare_upload(
                    ProtocolType::Http,
                    "127.0.0.1",
                    server.port,
                    None,
                    invalid,
                    None,
                    CancellationToken::new(),
                )
                .await,
            400,
        );
    }
    // A malformed request must not block the next legitimate decision.
    assert_status(
        client
            .prepare_upload(
                ProtocolType::Http,
                "127.0.0.1",
                server.port,
                None,
                prepare_upload_request(&[file]),
                None,
                CancellationToken::new(),
            )
            .await,
        403,
    );
}

#[tokio::test]
async fn test_empty_prepare_acceptance_requires_complete_bounded_text_preview() {
    let (event_tx, mut events) = mpsc::channel::<ServerEventV2>(16);
    let (_stop_tx, stop_rx) = oneshot::channel();
    let handle = start_loopback(
        0,
        None,
        ClientInfo {
            alias: "inline proof receiver".into(),
            version: "2.2".into(),
            device_model: None,
            device_type: None,
            token: "inline-proof".into(),
        },
        None,
        Some(ServerConfigV2 {
            pin: None,
            verify_checksums: true,
            event_tx,
            receive_timeouts: Default::default(),
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .unwrap();
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let with_preview = |kind: &str, size: u64, preview: &str| {
        let mut file = file_dto("inline", "inline.txt", size);
        file.file_type = kind.into();
        file.preview = Some(preview.into());
        file
    };
    let oversized = "a".repeat(16 * 1024 + 1);
    let limit = "b".repeat(16 * 1024);
    let cases = [
        (
            "ordinary",
            vec![file_dto("ordinary", "ordinary.bin", 1)],
            500,
            true,
        ),
        (
            "truncated",
            vec![with_preview("text/plain", 7, "你好")],
            500,
            true,
        ),
        (
            "inconsistent length",
            vec![with_preview("text/plain", 2, "你好")],
            500,
            true,
        ),
        (
            "non-text preview",
            vec![with_preview("application/octet-stream", 1, "x")],
            500,
            true,
        ),
        (
            "oversize",
            vec![with_preview(
                "text/plain",
                oversized.len() as u64,
                &oversized,
            )],
            500,
            true,
        ),
        (
            "oversize false size",
            vec![with_preview("text/plain", 1, &oversized)],
            500,
            true,
        ),
        (
            "multiple files",
            vec![
                with_preview("text/plain", 1, "x"),
                file_dto("other", "other.bin", 1),
            ],
            500,
            true,
        ),
        (
            "full UTF8",
            vec![with_preview("text/plain", 6, "你好")],
            204,
            false,
        ),
        (
            "legacy text",
            vec![with_preview("text", 3, "abc")],
            204,
            false,
        ),
        (
            "exact preview limit",
            vec![with_preview("text/plain", limit.len() as u64, &limit)],
            204,
            false,
        ),
        (
            "empty inline",
            vec![with_preview("text/plain", 0, "")],
            204,
            false,
        ),
    ];

    let mut observed = Vec::new();
    let mut expected = Vec::new();
    for (label, files, expected_status, expected_abort) in cases {
        let prepare = client.prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            handle.port(),
            None,
            prepare_upload_request(&files),
            None,
            CancellationToken::new(),
        );
        tokio::pin!(prepare);
        let event = tokio::select! {
            event = tokio::time::timeout(Duration::from_secs(2), events.recv()) => event.unwrap().unwrap(),
            _ = &mut prepare => panic!("{label}: prepare did not reach its app decision"),
        };
        let ServerEventV2::PrepareUpload {
            session_id,
            decision_tx,
            ..
        } = event
        else {
            panic!("{label}: unexpected event {event:?}")
        };
        decision_tx
            .send(PrepareUploadDecisionV2::Accept(Default::default()))
            .unwrap();
        let status = match tokio::time::timeout(Duration::from_secs(2), prepare)
            .await
            .expect("prepare hung after empty decision")
        {
            Ok(result) => {
                assert!(result.response.is_none());
                result.status_code
            }
            Err(ClientError::StatusCode(error)) => error.status,
            Err(error) => panic!("{label}: unexpected transport error: {error}"),
        };
        let aborted = match events.try_recv() {
            Ok(ServerEventV2::PrepareUploadAborted {
                session_id: aborted_id,
                ..
            }) => {
                assert_eq!(aborted_id, session_id);
                true
            }
            Err(mpsc::error::TryRecvError::Empty) => false,
            other => panic!("{label}: unexpected terminal event {other:?}"),
        };
        observed.push((label, status, aborted));
        expected.push((label, expected_status, expected_abort));
    }

    // The old rejected/inline request must release its exact slot, and a
    // legitimate ordinary accepted subset still receives only that file.
    let prepare = client.prepare_upload(
        ProtocolType::Http,
        "127.0.0.1",
        handle.port(),
        None,
        prepare_upload_request(&[file_dto("b", "b.bin", 1), file_dto("skip", "skip.bin", 1)]),
        None,
        CancellationToken::new(),
    );
    tokio::pin!(prepare);
    let event = tokio::select! {
        event = tokio::time::timeout(Duration::from_secs(2), events.recv()) => event.unwrap().unwrap(),
        _ = &mut prepare => panic!("new valid prepare did not reach app"),
    };
    let ServerEventV2::PrepareUpload { decision_tx, .. } = event else {
        panic!("unexpected subset event {event:?}")
    };
    decision_tx
        .send(PrepareUploadDecisionV2::Accept(
            ["b".into()].into_iter().collect(),
        ))
        .unwrap();
    let response = tokio::time::timeout(Duration::from_secs(2), prepare)
        .await
        .unwrap()
        .unwrap();
    assert_eq!(response.status_code, 200);
    let accepted = response.response.unwrap();
    assert_eq!(accepted.files.keys().collect::<Vec<_>>(), vec!["b"]);
    let upload = upload_bytes(
        &client,
        handle.port(),
        &accepted.session_id,
        "b",
        &accepted.files["b"],
        b"b",
    );
    tokio::pin!(upload);
    let event = tokio::select! {
        event = tokio::time::timeout(Duration::from_secs(2), events.recv()) => event.unwrap().unwrap(),
        _ = &mut upload => panic!("new subset upload ended before target"),
    };
    let ServerEventV2::FileUpload {
        session_id,
        file_id,
        target_tx,
        ..
    } = event
    else {
        panic!("unexpected subset upload event {event:?}")
    };
    assert_eq!(session_id, accepted.session_id);
    assert_eq!(file_id, "b");
    let (binary_tx, mut binary_rx) = mpsc::channel(2);
    let (result_tx, result_rx) = oneshot::channel();
    target_tx
        .send(FileUploadTarget::Stream {
            binary_tx,
            result_rx,
        })
        .unwrap();
    let consumer = tokio::spawn(async move {
        let mut bytes = Vec::new();
        while let Some(chunk) = binary_rx.recv().await {
            bytes.extend_from_slice(&chunk);
        }
        result_tx.send(Ok(())).unwrap();
        bytes
    });
    tokio::time::timeout(Duration::from_secs(2), upload)
        .await
        .unwrap()
        .unwrap();
    assert_eq!(consumer.await.unwrap(), b"b");
    assert!(matches!(
        tokio::time::timeout(Duration::from_secs(2), events.recv()).await.unwrap().unwrap(),
        ServerEventV2::SessionEnd { session_id, reason: SessionEndReasonV2::Finished, .. } if session_id == accepted.session_id
    ));
    assert_eq!(observed, expected);
}

#[tokio::test]
async fn test_prepare_protocol_invalid_decision_is_not_empty_or_partial_success() {
    let (event_tx, mut event_rx) = mpsc::channel::<ServerEventV2>(16);
    let (_stop_tx, stop_rx) = oneshot::channel::<()>();
    let (aborted_tx, mut aborted_rx) = mpsc::channel::<String>(8);
    let handle = start_loopback(
        0,
        None,
        ClientInfo {
            alias: "Test Server".to_string(),
            version: "2.2".to_string(),
            device_model: None,
            device_type: None,
            token: "server-fingerprint".to_string(),
        },
        None,
        Some(ServerConfigV2 {
            pin: None,
            verify_checksums: true,
            event_tx,
            receive_timeouts: Default::default(),
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .expect("synthetic server");
    tokio::spawn(async move {
        let mut count = 0;
        let mut expected = std::collections::HashSet::new();
        while let Some(event) = event_rx.recv().await {
            match event {
                ServerEventV2::PrepareUpload {
                    session_id,
                    decision_tx,
                    ..
                } => {
                    count += 1;
                    let decision = match count {
                        1 => PrepareUploadDecisionV2::Accept(
                            ["unoffered".to_string()].into_iter().collect(),
                        ),
                        2 => PrepareUploadDecisionV2::Accept(
                            ["file-a".to_string(), "unoffered".to_string()]
                                .into_iter()
                                .collect(),
                        ),
                        _ => PrepareUploadDecisionV2::Decline,
                    };
                    if count <= 2 {
                        expected.insert(session_id);
                    }
                    let _ = decision_tx.send(decision);
                }
                ServerEventV2::PrepareUploadAborted { session_id, .. } => {
                    assert!(
                        expected.remove(&session_id),
                        "must retire the exact invalid pending request"
                    );
                    let _ = aborted_tx.send(session_id).await;
                }
                _ => {}
            }
        }
    });
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    for _ in 0..2 {
        let result = client
            .prepare_upload(
                ProtocolType::Http,
                "127.0.0.1",
                handle.port(),
                None,
                prepare_upload_request(&[file_dto("file-a", "a.bin", 1)]),
                None,
                CancellationToken::new(),
            )
            .await;
        assert_status(result, 500);
        tokio::time::timeout(Duration::from_secs(2), aborted_rx.recv())
            .await
            .expect("invalid decision abort must be observed")
            .expect("abort event");
    }
    assert_status(
        client
            .prepare_upload(
                ProtocolType::Http,
                "127.0.0.1",
                handle.port(),
                None,
                prepare_upload_request(&[file_dto("file-a", "a.bin", 1)]),
                None,
                CancellationToken::new(),
            )
            .await,
        403,
    );
}

// Read a bounded literal loopback fixture request including its JSON body.
// These peer stubs exercise the real reqwest client, not a fake client adapter.
async fn fixture_request_line(stream: &mut tokio::net::TcpStream) -> String {
    use tokio::io::AsyncReadExt;
    let mut data = Vec::new();
    let end = loop {
        if let Some(index) = data.windows(4).position(|w| w == b"\r\n\r\n") {
            break index + 4;
        }
        let mut chunk = [0u8; 4096];
        let n = stream.read(&mut chunk).await.unwrap();
        assert_ne!(n, 0);
        data.extend_from_slice(&chunk[..n]);
        assert!(data.len() < 64 * 1024);
    };
    let headers = String::from_utf8_lossy(&data[..end]);
    let first = headers.lines().next().unwrap().to_string();
    let body_len = headers
        .lines()
        .filter_map(|line| line.split_once(':'))
        .find_map(|(key, value)| {
            if key.eq_ignore_ascii_case("content-length") {
                value.trim().parse::<usize>().ok()
            } else {
                None
            }
        })
        .unwrap_or(0);
    while data.len() < end + body_len {
        let mut chunk = [0u8; 4096];
        let n = stream.read(&mut chunk).await.unwrap();
        assert_ne!(n, 0);
        data.extend_from_slice(&chunk[..n]);
    }
    first
}

async fn fixture_respond(stream: &mut tokio::net::TcpStream, status: &str, body: &str) {
    use tokio::io::AsyncWriteExt;
    let response = format!(
        "HTTP/1.1 {status}\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
        body.len()
    );
    stream.write_all(response.as_bytes()).await.unwrap();
    stream.shutdown().await.unwrap();
}

#[tokio::test]
async fn test_prepare_protocol_client_rejects_invalid_status_and_accepted_map() {
    for (status, body, retire) in [
        (
            "201 Created",
            r#"{"sessionId":"remote-proof","files":{"file-a":"token"}}"#,
            true,
        ),
        (
            "200 OK",
            r#"{"sessionId":"remote-proof","files":{"unoffered":"token"}}"#,
            true,
        ),
        ("200 OK", r#"{"sessionId":"remote-proof","files":{}}"#, true),
        (
            "200 OK",
            r#"{"sessionId":"remote-proof","files":{"file-a":" "}}"#,
            true,
        ),
        (
            "200 OK",
            r#"{"sessionId":" ","files":{"file-a":"token"}}"#,
            false,
        ),
    ] {
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let port = listener.local_addr().unwrap().port();
        let peer = tokio::spawn(async move {
            let (mut stream, _) = listener.accept().await.unwrap();
            assert!(
                fixture_request_line(&mut stream)
                    .await
                    .contains("/prepare-upload")
            );
            fixture_respond(&mut stream, status, body).await;
            drop(stream);
            if retire {
                let (mut cancel, _) =
                    tokio::time::timeout(Duration::from_secs(6), listener.accept())
                        .await
                        .expect("exact cancel must be bounded")
                        .unwrap();
                let line = fixture_request_line(&mut cancel).await;
                assert!(
                    line.contains("/cancel?sessionId=remote-proof"),
                    "wrong cancel target: {line}"
                );
                fixture_respond(&mut cancel, "200 OK", "").await;
            }
        });
        let client = LsHttpClientV2::try_new_without_cert().unwrap();
        let result = tokio::time::timeout(
            Duration::from_secs(8),
            client.prepare_upload(
                ProtocolType::Http,
                "127.0.0.1",
                port,
                None,
                prepare_upload_request(&[file_dto("file-a", "a.bin", 1)]),
                None,
                CancellationToken::new(),
            ),
        )
        .await
        .expect("prepare invalid response must finish");
        if retire {
            match result {
                Err(ClientError::InvalidPrepareResponse {
                    status: actual,
                    remote_session_id,
                    cancellation_acknowledged: true,
                }) => {
                    assert_eq!(actual, status[..3].parse::<u16>().unwrap());
                    assert_eq!(remote_session_id, "remote-proof");
                }
                Err(other) => panic!(
                    "known invalid acceptance must report exact acknowledged retirement: {other:?}"
                ),
                Ok(_) => panic!("invalid acceptance succeeded"),
            }
        } else {
            assert!(
                matches!(result, Err(ClientError::StatusCode(_))),
                "invalid response without usable ID must fail without guessing identity"
            );
        }
        peer.await.unwrap();
    }
}

#[tokio::test]
async fn test_prepare_protocol_cancel_rejects_http_failure() {
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let port = listener.local_addr().unwrap().port();
    let peer = tokio::spawn(async move {
        let (mut stream, _) = listener.accept().await.unwrap();
        assert!(
            fixture_request_line(&mut stream)
                .await
                .contains("/cancel?sessionId=remote-proof")
        );
        fixture_respond(&mut stream, "403 Forbidden", "").await;
    });
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    assert_status(
        client
            .cancel(ProtocolType::Http, "127.0.0.1", port, "remote-proof")
            .await,
        403,
    );
    peer.await.unwrap();
}

#[tokio::test]
async fn test_prepare_protocol_cancel_does_not_accept_a_stalled_success_body() {
    use tokio::io::AsyncWriteExt;
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let port = listener.local_addr().unwrap().port();
    let peer = tokio::spawn(async move {
        let (mut stream, _) = listener.accept().await.unwrap();
        assert!(
            fixture_request_line(&mut stream)
                .await
                .contains("/cancel?sessionId=remote-proof")
        );
        stream
            .write_all(b"HTTP/1.1 200 OK\r\nContent-Length: 8\r\nConnection: close\r\n\r\n")
            .await
            .unwrap();
        // A peer that sends only successful headers is not allowed to stall
        // completion of an exact cancellation or report a complete response.
        std::future::pending::<()>().await;
    });
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let result = tokio::time::timeout(
        Duration::from_secs(7),
        client.cancel(ProtocolType::Http, "127.0.0.1", port, "remote-proof"),
    )
    .await
    .expect("cancel response must be bounded");
    peer.abort();
    assert!(
        result.is_err(),
        "a partial response is not a completed cancel acknowledgement"
    );
}

#[tokio::test]
async fn test_prepare_protocol_client_reports_unconfirmed_remote_retirement() {
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let port = listener.local_addr().unwrap().port();
    let peer = tokio::spawn(async move {
        let (mut first, _) = listener.accept().await.unwrap();
        assert!(
            fixture_request_line(&mut first)
                .await
                .contains("/prepare-upload")
        );
        fixture_respond(
            &mut first,
            "200 OK",
            r#"{"sessionId":"remote-proof","files":{"unoffered":"token"}}"#,
        )
        .await;
        drop(first);
        let (mut cancel, _) = listener.accept().await.unwrap();
        assert!(
            fixture_request_line(&mut cancel)
                .await
                .contains("/cancel?sessionId=remote-proof")
        );
        fixture_respond(&mut cancel, "403 Forbidden", "").await;
    });
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let result = tokio::time::timeout(
        Duration::from_secs(8),
        client.prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            port,
            None,
            prepare_upload_request(&[file_dto("file-a", "a.bin", 1)]),
            None,
            CancellationToken::new(),
        ),
    )
    .await
    .expect("invalid response retirement is bounded");
    match result {
        Err(ClientError::InvalidPrepareResponse {
            status: 200,
            remote_session_id,
            cancellation_acknowledged: false,
        }) => assert_eq!(remote_session_id, "remote-proof"),
        Err(other) => panic!("unconfirmed exact cancellation must preserve known ID: {other:?}"),
        Ok(_) => panic!("invalid acceptance succeeded"),
    }
    peer.await.unwrap();
}
