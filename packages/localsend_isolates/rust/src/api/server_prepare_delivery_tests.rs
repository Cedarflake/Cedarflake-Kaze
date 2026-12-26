use super::*;
use localsend::http::client::{ClientError, LsHttpClientV2};
use localsend::http::dto_v2::{PrepareUploadRequestDtoV2, PrepareUploadResultV2};
use localsend::http::server::ReceivePhaseTimeouts;
use std::time::Duration;

const DELIVERY: Duration = Duration::from_millis(100);
const BOUND: Duration = Duration::from_secs(3);

struct Fixture {
    server: Arc<RsHttpServer>,
    event_tx: mpsc::Sender<ServerEventV2>,
    port: u16,
}

async fn fixture() -> Fixture {
    let (event_tx, event_rx) = mpsc::channel(1);
    let (stop_tx, stop_rx) = oneshot::channel();
    let handle = localsend::http::server::start_with_port(
        0,
        None,
        ClientInfo {
            alias: "bridge-expiry-fixture".into(),
            version: "2.2".into(),
            device_model: None,
            device_type: None,
            token: "receiver".into(),
        },
        None,
        Some(ServerConfigV2 {
            pin: None,
            verify_checksums: true,
            event_tx: event_tx.clone(),
            receive_timeouts: ReceivePhaseTimeouts {
                event_delivery: DELIVERY,
                prepare_decision: Duration::from_millis(180),
                upload_target: Duration::from_millis(300),
            },
        }),
        WebConfig::default(),
        stop_rx,
    )
    .await
    .unwrap();
    let port = handle.port();
    let server = Arc::new(RsHttpServer {
        instance: Arc::new(ServerInstance {
            handle,
            stop_tx: Mutex::new(Some(stop_tx)),
            stopped: CancellationToken::new(),
        }),
        event_rx: Mutex::new(Some(event_rx)),
        pending_decision: Mutex::new(None),
        observed_prepare: Mutex::new(None),
        pending_uploads: Mutex::new(HashMap::new()),
        pending_publications: Mutex::new(HashMap::new()),
        web_event_rx: Mutex::new(None),
        pending_download_decisions: Mutex::new(HashMap::new()),
        pending_downloads: Mutex::new(HashMap::new()),
        internal_event_rx: Mutex::new(None),
    });
    Fixture {
        server,
        event_tx,
        port,
    }
}

async fn prepare(port: u16, id: &str) -> Result<PrepareUploadResultV2, ClientError> {
    LsHttpClientV2::try_new_without_cert()
        .unwrap()
        .prepare_upload(
            ProtocolType::Http,
            "127.0.0.1",
            port,
            None,
            PrepareUploadRequestDtoV2 {
                info: RegisterDtoV2 {
                    alias: id.into(),
                    version: "2.2".into(),
                    device_model: None,
                    device_type: None,
                    fingerprint: id.into(),
                    port: 53317,
                    protocol: ProtocolType::Http,
                    download: false,
                },
                files: [(
                    id.into(),
                    FileDto {
                        id: id.into(),
                        file_name: format!("{id}.bin"),
                        size: 1,
                        file_type: "application/octet-stream".into(),
                        sha256: None,
                        preview: None,
                        metadata: None,
                    },
                )]
                .into_iter()
                .collect(),
            },
            None,
            CancellationToken::new(),
        )
        .await
}

fn assert_expired(result: Result<PrepareUploadResultV2, ClientError>) {
    assert!(matches!(result, Err(ClientError::StatusCode(error)) if error.status == 408));
}

async fn next(events: &mut mpsc::UnboundedReceiver<RsServerEvent>) -> RsServerEvent {
    tokio::time::timeout(BOUND, events.recv())
        .await
        .expect("bridge did not converge")
        .expect("bridge stream closed")
}

fn start_observer(
    server: Arc<RsHttpServer>,
) -> (
    mpsc::UnboundedReceiver<RsServerEvent>,
    tokio::task::JoinHandle<bool>,
) {
    let (tx, rx) = mpsc::unbounded_channel();
    let worker = tokio::spawn(async move {
        server
            .listen_with(|event| tx.send(event).map_err(|_| ()))
            .await
    });
    (rx, worker)
}

#[tokio::test]
async fn queued_prepare_expired_with_full_event_queue_never_presents_dead_prompt() {
    let f = fixture().await;
    assert_expired(
        tokio::time::timeout(BOUND, prepare(f.port, "a"))
            .await
            .unwrap(),
    );
    // Hold the capacity-one queue over the injected terminal delivery
    // deadline, beginning only after the actual HTTP 408.
    tokio::time::sleep(DELIVERY * 2).await;
    assert_eq!(f.server.event_rx.lock().await.as_ref().unwrap().len(), 1);
    let (mut observed, worker) = start_observer(f.server.clone());
    let b = tokio::spawn(prepare(f.port, "b"));
    let RsServerEvent::PrepareUpload {
        session_id, files, ..
    } = next(&mut observed).await
    else {
        panic!("a never-presented expired prompt must not emit a phantom terminal");
    };
    assert!(
        files.contains_key("b"),
        "bridge presented stale request a after it expired"
    );
    f.server
        .respond_prepare_upload(session_id.clone(), Some(vec!["b".into()]))
        .await
        .unwrap();
    assert_eq!(
        b.await.unwrap().unwrap().response.unwrap().session_id,
        session_id
    );
    assert!(
        f.server
            .instance
            .handle
            .cancel_v2_session(&session_id)
            .await
    );
    f.server.instance.stop().await;
    assert!(worker.await.unwrap());
}

#[tokio::test]
async fn already_presented_prepare_expiry_converges_after_terminal_event_is_lost_and_late_reply() {
    let f = fixture().await;
    let a = tokio::spawn(prepare(f.port, "a"));
    let mut queued = f.server.event_rx.lock().await.take().unwrap();
    let first = tokio::time::timeout(BOUND, queued.recv())
        .await
        .unwrap()
        .unwrap();
    let mut emitted = Vec::new();
    assert!(
        f.server
            .handle_server_event(
                &mut |event| {
                    emitted.push(event);
                    Ok(())
                },
                first
            )
            .await
    );
    let RsServerEvent::PrepareUpload {
        session_id: a_id, ..
    } = emitted.pop().unwrap()
    else {
        panic!("expected displayed request A");
    };
    f.event_tx
        .try_send(ServerEventV2::ListenerFailed {
            error: "fixture occupies event queue".into(),
        })
        .unwrap();
    assert_expired(tokio::time::timeout(BOUND, a).await.unwrap().unwrap());
    tokio::time::sleep(DELIVERY * 2).await;
    assert!(matches!(
        queued.try_recv().unwrap(),
        ServerEventV2::ListenerFailed { .. }
    ));
    assert!(matches!(
        queued.try_recv(),
        Err(mpsc::error::TryRecvError::Empty)
    ));
    // A late UI decision consumes its original responder but must not
    // destroy the authority for the already-shown prompt.
    assert!(
        f.server
            .respond_prepare_upload(a_id.clone(), Some(vec!["a".into()]))
            .await
            .is_err()
    );

    *f.server.event_rx.lock().await = Some(queued);
    let (mut observed, worker) = start_observer(f.server.clone());
    let b = tokio::spawn(prepare(f.port, "b"));
    let event = next(&mut observed).await;
    assert!(
        matches!(
            event, RsServerEvent::SessionEnd { session_id, reason: SessionEndReasonV2::Expired } if session_id == a_id
        ),
        "already-shown A did not receive its exact authoritative expiry before B"
    );
    let RsServerEvent::PrepareUpload {
        session_id: b_id,
        files,
        ..
    } = next(&mut observed).await
    else {
        panic!("expected independent request B");
    };
    assert!(files.contains_key("b"));
    assert_ne!(a_id, b_id);
    assert!(f.server.respond_prepare_upload(a_id, None).await.is_err());
    f.server
        .respond_prepare_upload(b_id.clone(), Some(vec!["b".into()]))
        .await
        .unwrap();
    assert_eq!(b.await.unwrap().unwrap().response.unwrap().session_id, b_id);
    assert!(f.server.instance.handle.cancel_v2_session(&b_id).await);
    f.server.instance.stop().await;
    assert!(worker.await.unwrap());
}

#[tokio::test]
async fn failed_terminal_delivery_retains_authority_and_queue_copy_cannot_duplicate_it() {
    let f = fixture().await;
    let a = tokio::spawn(prepare(f.port, "a"));
    let mut queued = f.server.event_rx.lock().await.take().unwrap();
    let first = tokio::time::timeout(BOUND, queued.recv())
        .await
        .unwrap()
        .unwrap();
    let mut presented = Vec::new();
    assert!(
        f.server
            .handle_server_event(
                &mut |event| {
                    presented.push(event);
                    Ok(())
                },
                first
            )
            .await
    );
    let RsServerEvent::PrepareUpload {
        session_id: a_id, ..
    } = presented.pop().unwrap()
    else {
        panic!("expected displayed A");
    };
    assert_expired(tokio::time::timeout(BOUND, a).await.unwrap().unwrap());
    let terminal = tokio::time::timeout(BOUND, queued.recv())
        .await
        .unwrap()
        .unwrap();

    let mut attempts = 0;
    assert!(!f.server.reconcile_prepare(&mut |event| {
        assert!(matches!(event, RsServerEvent::SessionEnd { session_id, reason: SessionEndReasonV2::Expired } if session_id == a_id));
        attempts += 1;
        Err(())
    }).await);
    assert_eq!(
        f.server
            .observed_prepare
            .lock()
            .await
            .as_ref()
            .unwrap()
            .session_id,
        a_id
    );
    assert!(f.server.reconcile_prepare(&mut |event| {
        assert!(matches!(event, RsServerEvent::SessionEnd { session_id, reason: SessionEndReasonV2::Expired } if session_id == a_id));
        attempts += 1;
        Ok(())
    }).await);
    assert!(f.server.observed_prepare.lock().await.is_none());
    assert!(
        f.server
            .handle_server_event(&mut |_| panic!("queued duplicate terminal"), terminal)
            .await
    );
    assert_eq!(attempts, 2);
    f.server.instance.stop().await;
}

#[tokio::test]
async fn normal_accepted_or_declined_prepare_has_no_phantom_expired_notification() {
    let f = fixture().await;
    let (mut observed, worker) = start_observer(f.server.clone());
    for (id, accept) in [("accept-a", true), ("decline-b", false), ("accept-c", true)] {
        let pending = tokio::spawn(prepare(f.port, id));
        let RsServerEvent::PrepareUpload {
            session_id, files, ..
        } = next(&mut observed).await
        else {
            panic!("normal settlement should not synthesize a terminal notification");
        };
        assert!(files.contains_key(id));
        let decision = accept.then(|| vec![id.to_string()]);
        f.server
            .respond_prepare_upload(session_id.clone(), decision)
            .await
            .unwrap();
        let result = pending.await.unwrap();
        if accept {
            assert_eq!(result.unwrap().response.unwrap().session_id, session_id);
            assert!(
                f.server
                    .instance
                    .handle
                    .cancel_v2_session(&session_id)
                    .await
            );
        } else {
            assert!(matches!(result, Err(ClientError::StatusCode(error)) if error.status == 403));
        }
    }
    f.server.instance.stop().await;
    assert!(worker.await.unwrap());
}
