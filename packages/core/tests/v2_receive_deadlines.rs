#![cfg(feature = "http")]

use localsend::crypto::cert::generate_self_signed;
use localsend::http::client::{ClientError, LsHttpClientV2};
use localsend::http::dto_v2::{
    PrepareUploadRequestDtoV2, PrepareUploadResponseDtoV2, RegisterDtoV2,
};
use localsend::http::server::common::save::FileUploadTarget;
use localsend::http::server::v2::{PrepareUploadDecisionV2, ServerEventV2, SessionEndReasonV2};
use localsend::http::server::web::WebConfig;
use localsend::http::server::{
    start_loopback, ReceivePhaseTimeouts, ServerConfigV2, ServerHandle, TlsConfig,
};
use localsend::http::state::ClientInfo;
use localsend::model::discovery::ProtocolType;
use localsend::model::transfer::FileDto;
use std::time::Duration;
use tokio::sync::{mpsc, oneshot};
use tokio_util::sync::CancellationToken;

// The receiver, not this outer fixture guard or the sending HTTP client,
// must produce a finite, explicit response and release the exact slot.
const TEST_BOUND: Duration = Duration::from_secs(2);

struct Fixture {
    client: LsHttpClientV2,
    sender: String,
    handle: ServerHandle,
    _stop_tx: oneshot::Sender<()>,
    event_tx: mpsc::Sender<ServerEventV2>,
    events: mpsc::Receiver<ServerEventV2>,
}

async fn start(capacity: usize) -> Fixture {
    let receiver = generate_self_signed().unwrap();
    let sender = generate_self_signed().unwrap();
    let client = LsHttpClientV2::try_new(
        &sender.private_key_pem,
        &sender.certificate_pem,
        Some(receiver.fingerprint.clone()),
        None,
    )
    .unwrap();
    let (event_tx, events) = mpsc::channel(capacity);
    let (stop_tx, stop_rx) = oneshot::channel();
    let handle = start_loopback(
        0,
        Some(TlsConfig {
            cert: receiver.certificate_pem,
            private_key: receiver.private_key_pem,
        }),
        ClientInfo {
            alias: "deadline receiver".into(),
            version: "2.2".into(),
            device_model: None,
            device_type: None,
            token: receiver.fingerprint,
        },
        None,
        Some(ServerConfigV2 {
            pin: None,
            verify_checksums: true,
            event_tx: event_tx.clone(),
            receive_timeouts: ReceivePhaseTimeouts {
                event_delivery: Duration::from_millis(200),
                prepare_decision: Duration::from_millis(350),
                upload_target: Duration::from_millis(350),
                upload_idle: Duration::from_millis(400),
            },
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .unwrap();
    Fixture {
        client,
        sender: sender.fingerprint,
        handle,
        _stop_tx: stop_tx,
        event_tx,
        events,
    }
}

fn offer(sender: &str, file_id: &str, size: u64) -> PrepareUploadRequestDtoV2 {
    PrepareUploadRequestDtoV2 {
        info: RegisterDtoV2 {
            alias: "deadline sender".into(),
            version: "2.2".into(),
            device_model: None,
            device_type: None,
            fingerprint: sender.into(),
            port: 53317,
            protocol: ProtocolType::Https,
            download: false,
        },
        files: [(
            file_id.into(),
            FileDto {
                id: file_id.into(),
                file_name: format!("{file_id}.bin"),
                size,
                file_type: "application/octet-stream".into(),
                sha256: None,
                preview: None,
                metadata: None,
            },
        )]
        .into_iter()
        .collect(),
    }
}

fn assert_status<T>(result: Result<T, ClientError>, expected: u16) {
    match result {
        Err(ClientError::StatusCode(err)) => assert_eq!(err.status, expected),
        Err(err) => panic!("expected explicit HTTP {expected}, got {err}"),
        Ok(_) => panic!("unexpected success (expected HTTP {expected})"),
    }
}

async fn next_event(events: &mut mpsc::Receiver<ServerEventV2>) -> ServerEventV2 {
    tokio::time::timeout(TEST_BOUND, events.recv())
        .await
        .expect("receiver did not emit a bounded event")
        .expect("event stream unexpectedly closed")
}

/// Accept one exact new request after an older request expired. No event from
/// A can be mistaken for B, even if the old application responder is retained.
async fn accept(f: &mut Fixture, id: &str, size: u64) -> PrepareUploadResponseDtoV2 {
    let pending = f.client.prepare_upload(
        ProtocolType::Https,
        "127.0.0.1",
        f.handle.port(),
        None,
        offer(&f.sender, id, size),
        None,
        CancellationToken::new(),
    );
    tokio::pin!(pending);
    let event = tokio::select! {
        event = next_event(&mut f.events) => event,
        _ = &mut pending => panic!("new request ended before the exact app decision"),
    };
    let ServerEventV2::PrepareUpload {
        files, decision_tx, ..
    } = event
    else {
        panic!("unexpected event before new prepare: {event:?}");
    };
    assert_eq!(files.len(), 1);
    assert!(files.contains_key(id));
    decision_tx
        .send(PrepareUploadDecisionV2::Accept(
            files.keys().cloned().collect(),
        ))
        .unwrap();
    tokio::time::timeout(TEST_BOUND, pending)
        .await
        .expect("new prepare never responded")
        .unwrap()
        .response
        .expect("accepted request has its own exact ID")
}

async fn receive_b(f: &mut Fixture, prepared: &PrepareUploadResponseDtoV2) {
    let upload = f.client.upload(
        ProtocolType::Https,
        "127.0.0.1",
        f.handle.port(),
        None,
        &prepared.session_id,
        "b",
        &prepared.files["b"],
        localsend::reqwest::Body::from("b"),
        CancellationToken::new(),
    );
    tokio::pin!(upload);
    let event = tokio::select! {
        event = next_event(&mut f.events) => event,
        _ = &mut upload => panic!("B upload ended before a new exact target claim"),
    };
    let ServerEventV2::FileUpload {
        session_id,
        file_id,
        target_tx,
        ..
    } = event
    else {
        panic!("unexpected event for B: {event:?}");
    };
    assert_eq!(session_id, prepared.session_id);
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
    tokio::time::timeout(TEST_BOUND, upload)
        .await
        .expect("B upload hung")
        .unwrap();
    assert_eq!(consumer.await.unwrap(), b"b");
    assert!(matches!(
        next_event(&mut f.events).await,
        ServerEventV2::SessionEnd { session_id, reason: SessionEndReasonV2::Finished, .. } if session_id == prepared.session_id
    ));
}

#[tokio::test]
async fn pending_decision_expires_and_late_response_cannot_claim_replacement() {
    let mut f = start(8).await;
    let (old_id, old_decision) = {
        let pending = f.client.prepare_upload(
            ProtocolType::Https,
            "127.0.0.1",
            f.handle.port(),
            None,
            offer(&f.sender, "a", 1),
            None,
            CancellationToken::new(),
        );
        tokio::pin!(pending);
        let event = tokio::select! {
            event = next_event(&mut f.events) => event,
            _ = &mut pending => panic!("prepare ended before application received it"),
        };
        let ServerEventV2::PrepareUpload {
            session_id,
            decision_tx,
            ..
        } = event
        else {
            panic!("unexpected event: {event:?}");
        };
        assert_status(
            tokio::time::timeout(TEST_BOUND, pending)
                .await
                .expect("pending human decision occupied receiver indefinitely"),
            408,
        );
        (session_id, decision_tx)
    };
    assert!(matches!(
        next_event(&mut f.events).await,
        ServerEventV2::SessionEnd { session_id, reason: SessionEndReasonV2::Expired, .. } if session_id == old_id
    ));
    assert!(old_decision.is_closed());
    let new = accept(&mut f, "b", 1).await;
    assert_ne!(new.session_id, old_id);
    assert!(old_decision
        .send(PrepareUploadDecisionV2::Accept(
            ["a".into()].into_iter().collect()
        ))
        .is_err());
    receive_b(&mut f, &new).await;
}

#[tokio::test]
async fn prepare_event_delivery_full_queue_is_bounded_and_does_not_leak_slot() {
    let mut f = start(1).await;
    f.event_tx
        .try_send(ServerEventV2::ListenerFailed {
            error: "fixture occupies queue".into(),
        })
        .unwrap();
    let result = tokio::time::timeout(
        TEST_BOUND,
        f.client.prepare_upload(
            ProtocolType::Https,
            "127.0.0.1",
            f.handle.port(),
            None,
            offer(&f.sender, "a", 1),
            None,
            CancellationToken::new(),
        ),
    )
    .await
    .expect("full app event queue left prepare request and slot hanging");
    assert_status(result, 503);
    assert!(matches!(
        next_event(&mut f.events).await,
        ServerEventV2::ListenerFailed { .. }
    ));
    // Since its prepare event never reached the consumer, no expiry prompt
    // should be fabricated. The queue and slot are available to B.
    let new = accept(&mut f, "b", 1).await;
    receive_b(&mut f, &new).await;
}

#[tokio::test]
async fn upload_idle_limit_detects_stopped_bodies_and_sinks_but_allows_slow_progress() {
    use bytes::Bytes;
    use futures_util::StreamExt;
    use tokio_stream::wrappers::ReceiverStream;

    let mut f = start(8).await;
    for scenario in ["body stalls", "sink stalls", "slow progress"] {
        let old = accept(&mut f, "a", 6).await;
        let (send, chunks) = mpsc::channel::<Bytes>(1);
        let body = localsend::reqwest::Body::wrap_stream(
            ReceiverStream::new(chunks).map(Ok::<_, std::io::Error>),
        );
        let upload = f.client.upload(
            ProtocolType::Https,
            "127.0.0.1",
            f.handle.port(),
            None,
            &old.session_id,
            "a",
            &old.files["a"],
            body,
            CancellationToken::new(),
        );
        let drive = async {
            send.send(Bytes::from_static(b"a")).await.unwrap();
            let ServerEventV2::FileUpload { target_tx, .. } = next_event(&mut f.events).await
            else {
                panic!("expected the upload target");
            };
            let (binary_tx, mut binary_rx) = mpsc::channel(1);
            let (mut result_tx, result_rx) = oneshot::channel();
            target_tx
                .send(FileUploadTarget::Stream {
                    binary_tx,
                    result_rx,
                })
                .unwrap();
            assert_eq!(binary_rx.recv().await.unwrap().as_ref(), b"a");
            if scenario == "body stalls" {
                // Retain the sender until the receiver itself closes the file.
                assert!(binary_rx.recv().await.is_none());
                drop(send);
                return;
            }
            for _ in 1..6 {
                if scenario == "slow progress" {
                    tokio::time::sleep(Duration::from_millis(110)).await;
                }
                send.send(Bytes::from_static(b"a")).await.unwrap();
                assert_eq!(binary_rx.recv().await.unwrap().as_ref(), b"a");
            }
            drop(send);
            assert!(binary_rx.recv().await.is_none());
            if scenario == "sink stalls" {
                result_tx.closed().await;
            } else {
                result_tx.send(Ok(())).unwrap();
            }
        };
        let (response, ()) =
            tokio::time::timeout(TEST_BOUND, async { tokio::join!(upload, drive) })
                .await
                .expect("stalled transfer kept the native slot");
        if scenario == "slow progress" {
            response.unwrap();
        } else {
            assert_status(response, 408);
        }
        assert!(matches!(next_event(&mut f.events).await,
            ServerEventV2::SessionEnd {session_id, ..} if session_id == old.session_id));
    }
    let new = accept(&mut f, "b", 1).await;
    receive_b(&mut f, &new).await;
}

#[tokio::test]
async fn target_claim_timeout_closes_exact_attempt_and_releases_slot() {
    let mut f = start(8).await;
    let old = accept(&mut f, "a", 1).await;
    let old_target = {
        let upload = f.client.upload(
            ProtocolType::Https,
            "127.0.0.1",
            f.handle.port(),
            None,
            &old.session_id,
            "a",
            &old.files["a"],
            localsend::reqwest::Body::from("x"),
            CancellationToken::new(),
        );
        tokio::pin!(upload);
        let event = tokio::select! {
            event = next_event(&mut f.events) => event,
            _ = &mut upload => panic!("upload ended before getting an app target claim"),
        };
        let ServerEventV2::FileUpload {
            session_id,
            file_id,
            target_tx,
            ..
        } = event
        else {
            panic!("unexpected event: {event:?}");
        };
        assert_eq!(session_id, old.session_id);
        assert_eq!(file_id, "a");
        assert_status(
            tokio::time::timeout(TEST_BOUND, upload)
                .await
                .expect("target claim occupied an active upload without limit"),
            408,
        );
        target_tx
    };
    assert!(old_target.is_closed());
    assert!(matches!(
        next_event(&mut f.events).await,
        ServerEventV2::SessionEnd { session_id, .. } if session_id == old.session_id
    ));
    let new = accept(&mut f, "b", 1).await;
    assert_ne!(new.session_id, old.session_id);
    let (binary_tx, _binary_rx) = mpsc::channel(1);
    let (_result_tx, result_rx) = oneshot::channel();
    assert!(old_target
        .send(FileUploadTarget::Stream {
            binary_tx,
            result_rx
        })
        .is_err());
    receive_b(&mut f, &new).await;
}

#[tokio::test]
async fn upload_target_event_full_queue_is_bounded_before_any_writer_is_created() {
    let mut f = start(1).await;
    let old = accept(&mut f, "a", 1).await;
    f.event_tx
        .try_send(ServerEventV2::ListenerFailed {
            error: "fixture occupies queue".into(),
        })
        .unwrap();
    let result = tokio::time::timeout(
        TEST_BOUND,
        f.client.upload(
            ProtocolType::Https,
            "127.0.0.1",
            f.handle.port(),
            None,
            &old.session_id,
            "a",
            &old.files["a"],
            localsend::reqwest::Body::from("a"),
            CancellationToken::new(),
        ),
    )
    .await
    .expect("full target event queue occupied active slot");
    assert!(matches!(&result, Err(ClientError::StatusCode(e)) if e.upload_rejection().is_none()));
    assert_status(result, 503);
    assert!(matches!(
        next_event(&mut f.events).await,
        ServerEventV2::ListenerFailed { .. }
    ));
    assert!(
        matches!(next_event(&mut f.events).await, ServerEventV2::SessionEnd { session_id, .. } if session_id == old.session_id)
    );
    let new = accept(&mut f, "b", 1).await;
    assert_ne!(old.session_id, new.session_id);
    receive_b(&mut f, &new).await;
}

#[tokio::test]
async fn unknown_cancel_with_full_event_queue_never_claims_acknowledgement() {
    let mut f = start(1).await;
    f.event_tx
        .try_send(ServerEventV2::ListenerFailed {
            error: "fixture occupies queue".into(),
        })
        .unwrap();
    let result = tokio::time::timeout(
        TEST_BOUND,
        f.client.cancel(
            ProtocolType::Https,
            "127.0.0.1",
            f.handle.port(),
            "unknown-exact-id",
        ),
    )
    .await
    .expect("reverse cancel hung while its event delivery queue was blocked");
    assert_status(result, 503);
    assert!(matches!(
        next_event(&mut f.events).await,
        ServerEventV2::ListenerFailed { .. }
    ));
    let new = accept(&mut f, "b", 1).await;
    receive_b(&mut f, &new).await;
}
