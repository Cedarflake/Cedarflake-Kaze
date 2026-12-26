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
    fixture_on_port(0).await
}

async fn fixture_on_port(port: u16) -> Fixture {
    let (event_tx, event_rx) = mpsc::channel(1);
    let (stop_tx, stop_rx) = oneshot::channel();
    let handle = localsend::http::server::start_loopback(
        port,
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
                ..Default::default()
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
        observed_active: Mutex::new(None),
        pending_uploads: Mutex::new(HashMap::new()),
        pending_publications: Mutex::new(HashMap::new()),
        web_event_rx: Mutex::new(None),
        pending_download_decisions: Mutex::new(HashMap::new()),
        inline_downloads: HashMap::new(),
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
    offer(port, id, None).await
}

async fn offer(
    port: u16,
    id: &str,
    text: Option<&str>,
) -> Result<PrepareUploadResultV2, ClientError> {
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
                        size: text.map_or(1, |message| message.len() as u64),
                        file_type: if text.is_some() {
                            "text/plain"
                        } else {
                            "application/octet-stream"
                        }
                        .into(),
                        sha256: None,
                        preview: text.map(String::from),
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
async fn stop_after_http_204_drains_the_inline_receipt_exactly_once() {
    let f = fixture().await;
    let pending = tokio::spawn(offer(f.port, "first", Some("message")));
    // Present the request and pause the observer until after port release.
    let event = tokio::time::timeout(BOUND, async {
        f.server
            .event_rx
            .lock()
            .await
            .as_mut()
            .unwrap()
            .recv()
            .await
            .unwrap()
    })
    .await
    .unwrap();
    let mut presented = Vec::new();
    assert!(
        f.server
            .handle_server_event(
                &mut |event| {
                    presented.push(event);
                    Ok(())
                },
                event
            )
            .await
    );
    let RsServerEvent::PrepareUpload { session_id, .. } = presented.pop().unwrap() else {
        panic!("missing inline offer");
    };
    f.server
        .respond_prepare_upload(session_id.clone(), Some(vec![]))
        .await
        .unwrap();
    assert_eq!(
        tokio::time::timeout(BOUND, pending)
            .await
            .unwrap()
            .unwrap()
            .unwrap()
            .status_code,
        204
    );
    f.server.instance.stop().await;
    let (mut observed, worker) = start_observer(f.server.clone());
    assert!(
        matches!(next(&mut observed).await, RsServerEvent::SessionEnd {
        session_id: id, reason: SessionEndReasonV2::Finished
    } if id == session_id)
    );
    assert!(tokio::time::timeout(BOUND, worker).await.unwrap().unwrap());
    assert!(observed.recv().await.is_none());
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

/// Unlike pending prepare expiry, these are actual accepted sessions whose
/// exact terminal event must survive a temporarily full consumer queue.
async fn prove_observed_active_terminal_survives_full_queue(finished: bool) {
    let f = fixture().await;
    let mut queued = f.server.event_rx.lock().await.take().unwrap();
    let a = tokio::spawn(prepare(f.port, "active-a"));
    let event = tokio::time::timeout(BOUND, queued.recv())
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
                event,
            )
            .await
    );
    let RsServerEvent::PrepareUpload {
        session_id: a_id, ..
    } = presented.pop().unwrap()
    else {
        panic!("A prepare not presented")
    };
    f.server
        .respond_prepare_upload(a_id.clone(), Some(vec!["active-a".into()]))
        .await
        .unwrap();
    let response = a.await.unwrap().unwrap().response.unwrap();
    assert_eq!(response.session_id, a_id);
    // Actively settle the prior pending observation. No pending abort or
    // expiry should be reported for this successfully accepted session.
    assert!(
        f.server
            .reconcile_prepare(&mut |_| panic!("phantom pending terminal"))
            .await
    );
    assert!(f.server.observed_prepare.lock().await.is_none());

    let occupy = || {
        f.event_tx
            .try_send(ServerEventV2::ListenerFailed {
                error: "fixture occupies event queue".into(),
            })
            .unwrap()
    };
    let reason = if finished {
        let port = f.port;
        let session = a_id.clone();
        let token = response.files["active-a"].clone();
        let uploading = tokio::spawn(async move {
            LsHttpClientV2::try_new_without_cert()
                .unwrap()
                .upload(
                    ProtocolType::Http,
                    "127.0.0.1",
                    port,
                    None,
                    &session,
                    "active-a",
                    &token,
                    localsend::reqwest::Body::from(vec![42]),
                    CancellationToken::new(),
                )
                .await
        });
        let event = tokio::time::timeout(BOUND, queued.recv())
            .await
            .unwrap()
            .unwrap();
        assert!(
            f.server
                .handle_server_event(
                    &mut |event| {
                        presented.push(event);
                        Ok(())
                    },
                    event,
                )
                .await
        );
        let RsServerEvent::FileUpload {
            session_id,
            file_id,
            attempt_id,
            ..
        } = presented.pop().unwrap()
        else {
            panic!("expected actual upload attempt")
        };
        assert_eq!(session_id, a_id);
        assert_eq!(file_id, "active-a");
        let target = f
            .server
            .pending_uploads
            .lock()
            .await
            .remove(&(session_id, file_id, attempt_id))
            .unwrap();
        let (binary_tx, mut binary_rx) = mpsc::channel(2);
        let (result_tx, result_rx) = oneshot::channel();
        occupy();
        target
            .send(FileUploadTarget::Stream {
                binary_tx,
                result_rx,
            })
            .unwrap();
        let bytes = tokio::spawn(async move {
            let mut bytes = Vec::new();
            while let Some(chunk) = binary_rx.recv().await {
                bytes.extend_from_slice(&chunk);
            }
            result_tx.send(Ok(())).unwrap();
            bytes
        });
        tokio::time::timeout(BOUND, uploading)
            .await
            .unwrap()
            .unwrap()
            .unwrap();
        assert_eq!(bytes.await.unwrap(), vec![42]);
        SessionEndReasonV2::Finished
    } else {
        occupy();
        LsHttpClientV2::try_new_without_cert()
            .unwrap()
            .cancel(ProtocolType::Http, "127.0.0.1", f.port, &a_id)
            .await
            .unwrap();
        SessionEndReasonV2::Cancelled
    };

    // Keep queue saturated beyond the existing bounded event delivery
    // deadline, after the actual HTTP operation completed. Release only the
    // filler. The original queue notification really could not be delivered.
    tokio::time::sleep(DELIVERY * 2).await;
    assert!(matches!(
        queued.try_recv().unwrap(),
        ServerEventV2::ListenerFailed { .. }
    ));
    assert!(matches!(
        queued.try_recv(),
        Err(mpsc::error::TryRecvError::Empty)
    ));
    *f.server.event_rx.lock().await = Some(queued);
    let (mut observed, worker) = start_observer(f.server.clone());
    let b = tokio::spawn(prepare(f.port, "active-b"));
    let first = next(&mut observed).await;
    let exact_a = matches!(&first, RsServerEvent::SessionEnd { session_id, reason: got } if session_id == &a_id && *got == reason);
    let b_event = if exact_a {
        next(&mut observed).await
    } else {
        first
    };
    let RsServerEvent::PrepareUpload {
        session_id: b_id,
        files,
        ..
    } = b_event
    else {
        panic!("expected independent request B after A terminal")
    };
    assert!(files.contains_key("active-b"));
    assert_ne!(a_id, b_id);
    f.server
        .respond_prepare_upload(b_id.clone(), Some(vec!["active-b".into()]))
        .await
        .unwrap();
    assert_eq!(b.await.unwrap().unwrap().response.unwrap().session_id, b_id);
    assert!(f.server.instance.handle.cancel_v2_session(&b_id).await);
    f.server.instance.stop().await;
    assert!(worker.await.unwrap());
    assert!(
        exact_a,
        "accepted A's {reason:?} was lost while its queue was full"
    );
}

#[tokio::test]
async fn already_observed_active_sender_cancellation_survives_full_queue() {
    prove_observed_active_terminal_survives_full_queue(false).await;
}

#[tokio::test]
async fn already_observed_active_finished_survives_full_queue() {
    prove_observed_active_terminal_survives_full_queue(true).await;
}

#[tokio::test]
async fn active_terminal_failed_sink_retires_listener_before_new_generation() {
    let f = fixture().await;
    let (tx, mut observed) = mpsc::unbounded_channel();
    let server = f.server.clone();
    let worker = tokio::spawn(async move {
        server
            .listen_with(|event| {
                let failed_terminal = matches!(event, RsServerEvent::SessionEnd { .. });
                tx.send(event).map_err(|_| ())?;
                if failed_terminal { Err(()) } else { Ok(()) }
            })
            .await
    });
    let a = tokio::spawn(prepare(f.port, "failed-sink-a"));
    let RsServerEvent::PrepareUpload {
        session_id: a_id, ..
    } = next(&mut observed).await
    else {
        panic!("expected actual prepare A")
    };
    f.server
        .respond_prepare_upload(a_id.clone(), Some(vec!["failed-sink-a".into()]))
        .await
        .unwrap();
    assert_eq!(a.await.unwrap().unwrap().status_code, 200);
    LsHttpClientV2::try_new_without_cert()
        .unwrap()
        .cancel(ProtocolType::Http, "127.0.0.1", f.port, &a_id)
        .await
        .unwrap();
    assert!(matches!(
        next(&mut observed).await,
        RsServerEvent::SessionEnd { session_id, reason: SessionEndReasonV2::Cancelled } if session_id == a_id
    ));
    assert!(tokio::time::timeout(BOUND, worker).await.unwrap().unwrap());
    let was_stopped = f.server.instance.stopped.is_cancelled();
    assert!(
        !f.server
            .listen_with(|_| panic!("a single-use listener cannot reattach"))
            .await
    );
    // Keep the failed exact notification, but close this listener. A new
    // generation starts with its own authority and listener on the same port.
    let retained = f
        .server
        .observed_active
        .lock()
        .await
        .as_ref()
        .unwrap()
        .lifecycle
        .clone();
    assert_eq!(
        retained.outcome(),
        ActiveSessionOutcome::Ended(SessionEndReasonV2::Cancelled)
    );
    // Cleanup the old implementation even on its expected RED.
    f.server.instance.stop().await;
    let replacement = fixture_on_port(f.port).await;
    let (mut events, replacement_worker) = start_observer(replacement.server.clone());
    let b = tokio::spawn(prepare(replacement.port, "replacement-b"));
    let RsServerEvent::PrepareUpload {
        session_id: b_id,
        files,
        ..
    } = next(&mut events).await
    else {
        panic!("replacement B received old terminal")
    };
    assert!(files.contains_key("replacement-b"));
    assert_ne!(a_id, b_id);
    replacement
        .server
        .respond_prepare_upload(b_id.clone(), Some(vec!["replacement-b".into()]))
        .await
        .unwrap();
    assert_eq!(b.await.unwrap().unwrap().status_code, 200);
    assert!(
        replacement
            .server
            .instance
            .handle
            .cancel_v2_session(&b_id)
            .await
    );
    replacement.server.instance.stop().await;
    assert!(replacement_worker.await.unwrap());
    assert!(
        was_stopped,
        "failed irreversible stream sink must retire its native listener"
    );
}

#[tokio::test]
async fn active_delivery_failure_does_not_claim_and_old_queue_copy_cannot_touch_b() {
    let f = fixture().await;
    let mut queued = f.server.event_rx.lock().await.take().unwrap();
    let mut presented = Vec::new();
    let a = tokio::spawn(prepare(f.port, "observed-a"));
    let event = tokio::time::timeout(BOUND, queued.recv())
        .await
        .unwrap()
        .unwrap();
    assert!(
        f.server
            .handle_server_event(
                &mut |event| {
                    presented.push(event);
                    Ok(())
                },
                event
            )
            .await
    );
    let RsServerEvent::PrepareUpload {
        session_id: a_id, ..
    } = presented.pop().unwrap()
    else {
        panic!("expected A")
    };
    f.server
        .respond_prepare_upload(a_id.clone(), Some(vec!["observed-a".into()]))
        .await
        .unwrap();
    assert_eq!(a.await.unwrap().unwrap().status_code, 200);
    assert!(
        f.server
            .reconcile_prepare(&mut |_| panic!("phantom pending terminal"))
            .await
    );
    LsHttpClientV2::try_new_without_cert()
        .unwrap()
        .cancel(ProtocolType::Http, "127.0.0.1", f.port, &a_id)
        .await
        .unwrap();
    let copy = tokio::time::timeout(BOUND, queued.recv())
        .await
        .unwrap()
        .unwrap();
    let mut deliveries = 0;
    assert!(!f.server.reconcile_active(&mut |event| {
        assert!(matches!(event, RsServerEvent::SessionEnd { session_id, reason: SessionEndReasonV2::Cancelled } if session_id == a_id));
        deliveries += 1;
        Err(())
    }).await);
    assert_eq!(
        f.server
            .observed_active
            .lock()
            .await
            .as_ref()
            .unwrap()
            .session_id,
        a_id
    );
    assert!(f.server.reconcile_active(&mut |event| {
        assert!(matches!(event, RsServerEvent::SessionEnd { session_id, reason: SessionEndReasonV2::Cancelled } if session_id == a_id));
        deliveries += 1;
        Ok(())
    }).await);
    assert_eq!(deliveries, 2, "failed sink did not claim terminal");
    assert!(f.server.observed_active.lock().await.is_none());

    let b = tokio::spawn(prepare(f.port, "observed-b"));
    let event = tokio::time::timeout(BOUND, queued.recv())
        .await
        .unwrap()
        .unwrap();
    assert!(
        f.server
            .handle_server_event(
                &mut |event| {
                    presented.push(event);
                    Ok(())
                },
                event
            )
            .await
    );
    let RsServerEvent::PrepareUpload {
        session_id: b_id, ..
    } = presented.pop().unwrap()
    else {
        panic!("expected B")
    };
    f.server
        .respond_prepare_upload(b_id.clone(), Some(vec!["observed-b".into()]))
        .await
        .unwrap();
    assert_eq!(b.await.unwrap().unwrap().status_code, 200);
    assert!(
        f.server
            .reconcile_prepare(&mut |_| panic!("phantom pending B terminal"))
            .await
    );
    assert!(
        f.server
            .handle_server_event(&mut |_| panic!("duplicate A terminal"), copy)
            .await
    );
    assert_eq!(
        f.server
            .observed_active
            .lock()
            .await
            .as_ref()
            .unwrap()
            .session_id,
        b_id
    );
    assert!(f.server.instance.handle.cancel_v2_session(&b_id).await);
    assert!(
        f.server
            .reconcile_active(&mut |_| panic!("local B cancellation must not emit terminal"))
            .await
    );
    f.server.instance.stop().await;
}

#[tokio::test]
async fn active_terminal_precedes_a_stale_timed_out_upload_target() {
    let f = fixture().await;
    let mut queued = f.server.event_rx.lock().await.take().unwrap();
    let mut presented = Vec::new();
    let a = tokio::spawn(prepare(f.port, "target-a"));
    let event = tokio::time::timeout(BOUND, queued.recv())
        .await
        .unwrap()
        .unwrap();
    assert!(
        f.server
            .handle_server_event(
                &mut |event| {
                    presented.push(event);
                    Ok(())
                },
                event
            )
            .await
    );
    let RsServerEvent::PrepareUpload {
        session_id: a_id, ..
    } = presented.pop().unwrap()
    else {
        panic!("expected A")
    };
    f.server
        .respond_prepare_upload(a_id.clone(), Some(vec!["target-a".into()]))
        .await
        .unwrap();
    let response = a.await.unwrap().unwrap().response.unwrap();
    assert!(
        f.server
            .reconcile_prepare(&mut |_| panic!("phantom pending event"))
            .await
    );
    // The full one-entry queue now holds the actual FileUpload target. No
    // consumer receives it, so the native control-phase deadline expires.
    let client = LsHttpClientV2::try_new_without_cert().unwrap();
    let upload = client.upload(
        ProtocolType::Http,
        "127.0.0.1",
        f.port,
        None,
        &a_id,
        "target-a",
        &response.files["target-a"],
        localsend::reqwest::Body::from(vec![42]),
        CancellationToken::new(),
    );
    assert!(
        matches!(
            tokio::time::timeout(BOUND, upload).await.unwrap(),
            Err(ClientError::StatusCode(error)) if error.status == 408
        ),
        "a failed target claim was not a successful file upload"
    );
    // Leave the bounded compatibility retry past its delivery deadline.
    tokio::time::sleep(DELIVERY * 2).await;
    let stale = queued.try_recv().unwrap();
    assert!(
        matches!(&stale, ServerEventV2::FileUpload { session_id, target_tx, .. } if session_id == &a_id && target_tx.is_closed())
    );
    assert!(matches!(
        queued.try_recv(),
        Err(mpsc::error::TryRecvError::Empty)
    ));
    assert!(
        f.server
            .handle_server_event(
                &mut |event| {
                    presented.push(event);
                    Ok(())
                },
                stale
            )
            .await
    );
    assert_eq!(
        presented.len(),
        1,
        "stale target must not ask Dart to allocate a file"
    );
    assert!(
        matches!(presented.pop().unwrap(), RsServerEvent::SessionEnd { session_id, reason: SessionEndReasonV2::Finished } if session_id == a_id)
    );
    assert!(f.server.pending_uploads.lock().await.is_empty());

    *f.server.event_rx.lock().await = Some(queued);
    let (mut observed, worker) = start_observer(f.server.clone());
    let b = tokio::spawn(prepare(f.port, "target-b"));
    let RsServerEvent::PrepareUpload {
        session_id: b_id,
        files,
        ..
    } = next(&mut observed).await
    else {
        panic!("expected independent B")
    };
    assert!(files.contains_key("target-b"));
    f.server
        .respond_prepare_upload(b_id.clone(), Some(vec!["target-b".into()]))
        .await
        .unwrap();
    assert_eq!(b.await.unwrap().unwrap().status_code, 200);
    assert!(f.server.instance.handle.cancel_v2_session(&b_id).await);
    f.server.instance.stop().await;
    assert!(worker.await.unwrap());
}
