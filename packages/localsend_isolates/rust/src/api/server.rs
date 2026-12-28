use super::receive_journal::{self, JournalStage};
use crate::frb_generated::StreamSink;
use bytes::Bytes;
use flutter_rust_bridge::frb;
pub use localsend::http::dto_v2::RegisterDtoV2;
use localsend::http::server::ServerConfigV2;
pub use localsend::http::server::TlsConfig;
use localsend::http::server::common::save::{
    FileUploadTarget, ReceiveError, ReceiveResult, writer_outcome,
};
use localsend::http::server::internal::{InternalConfig, InternalEvent};
pub use localsend::http::server::v2::SessionEndReasonV2;
use localsend::http::server::v2::{
    ActiveSessionLifecycle, ActiveSessionOutcome, PrepareLifecycle, PrepareOutcome,
    PrepareUploadDecisionV2, ServerEventV2, SessionEndAuthority,
};
use localsend::http::server::web::{
    WebConfig, WebDownloadConfig, WebDownloadEvent, WebMode as CoreWebMode,
};
pub use localsend::http::server::web::{WebI18n, WebPages};
use localsend::http::state::ClientInfo;
use localsend::model::discovery::DeviceType;
use localsend::model::discovery::ProtocolType;
use localsend::model::transfer::{FileContent, FileDto};
use std::collections::HashMap;
use std::sync::Arc;
use tokio::sync::{Mutex, mpsc, oneshot};
use tokio_util::sync::CancellationToken;

/// Only an explicit publication grant permits moving the receiver's work copy.
pub enum RsReceiveEvent {
    Progress {
        progress: f64,
    },
    Granted,
    Failed {
        kind: RsReceiveFailureKind,
        message: String,
    },
}

pub enum RsReceiveFailureKind {
    DurabilityUncertain,
    Interrupted,
    CancelledByReceiver,
    RetryableChecksumMismatch,
    ChecksumRetriesExhausted,
    IdleTimeout,
    Failed,
}

impl From<ReceiveError> for RsReceiveEvent {
    fn from(error: ReceiveError) -> Self {
        let kind = match error {
            ReceiveError::DurabilityUncertain(_) => RsReceiveFailureKind::DurabilityUncertain,
            ReceiveError::ShortBody { .. } | ReceiveError::Aborted => {
                RsReceiveFailureKind::Interrupted
            }
            ReceiveError::CancelledByReceiver => RsReceiveFailureKind::CancelledByReceiver,
            ReceiveError::ChecksumMismatch => RsReceiveFailureKind::RetryableChecksumMismatch,
            ReceiveError::ChecksumRetriesExhausted => {
                RsReceiveFailureKind::ChecksumRetriesExhausted
            }
            ReceiveError::IdleTimeout => RsReceiveFailureKind::IdleTimeout,
            ReceiveError::Failed(_) => RsReceiveFailureKind::Failed,
        };
        Self::Failed {
            kind,
            message: error.to_string(),
        }
    }
}

/// Events emitted by the HTTP server that must be handled by the application.
///
/// [RsServerEvent::PrepareUpload] must be answered with [RsHttpServer::respond_prepare_upload]
/// and [RsServerEvent::FileUpload] with [RsHttpServer::respond_file_upload_with_result].
///
/// The `ip` of an event renders a link-local IPv6 peer as `fe80::1%3`,
/// including the interface scope, which the Rust HTTP client accepts back as
/// a host.
pub enum RsServerEvent {
    /// A device registered itself via `POST /api/localsend/v2/register`.
    ///
    /// On TLS, this event is only emitted when `info.fingerprint` matches the
    /// fingerprint of the client certificate verified during the mTLS
    /// handshake, so the fingerprint cannot be spoofed.
    Register { ip: String, info: RegisterDtoV2 },

    /// A sender requests to upload files via `POST /api/localsend/v2/prepare-upload`.
    PrepareUpload {
        /// The session ID the upload session will have when the request is accepted.
        session_id: String,
        ip: String,
        info: RegisterDtoV2,
        /// Verified client certificate identity. Absent on plain HTTP or anonymous TLS.
        sender_fingerprint: Option<String>,
        files: HashMap<String, FileDto>,
    },

    /// An accepted file is being uploaded via `POST /api/localsend/v2/upload`.
    FileUpload {
        session_id: String,
        file_id: String,
        attempt_id: String,
        file: FileDto,
    },

    /// An upload session ended.
    SessionEnd {
        session_id: String,
        reason: SessionEndReasonV2,
    },

    /// A prepare-upload request was aborted before a session was created,
    /// e.g. the sender disconnected while the application was still deciding.
    /// The [RsServerEvent::PrepareUpload] with the same session ID
    /// no longer needs to be answered.
    PrepareUploadAborted { session_id: String },

    /// `POST /api/localsend/v2/cancel` was received for a session this server
    /// does not manage: the remote device cancels a transfer this application
    /// is currently *sending* to it. The application must verify that [ip]
    /// matches the target of the send session before cancelling it.
    CancelReceived { ip: String, session_id: String },

    /// A web client requests to download the shared files via `POST /api/localsend/v2/prepare-download`.
    ///
    /// Must be answered with [RsHttpServer::respond_prepare_download].
    WebPrepareDownload {
        ip: String,
        session_id: String,
        user_agent: Option<String>,
    },

    /// The browser is no longer waiting for this decision.
    WebPrepareDownloadAborted { session_id: String },

    /// A web client downloads an offered file via `GET /api/localsend/v2/download`.
    ///
    /// Must be answered with [RsHttpServer::respond_file_download].
    WebFileDownload {
        session_id: String,
        file_id: String,
        file: FileDto,
    },

    /// Another application instance requested the running application to show itself
    /// via `POST /api/localsend/v2/show`.
    Show {
        /// Command-line arguments forwarded by the other application instance.
        args: Vec<String>,
    },

    /// The listening socket failed permanently, e.g. because the OS
    /// invalidated it while the application was suspended (iOS reclaims the
    /// sockets of suspended apps). The server has stopped itself; the
    /// application must restart it to become reachable again.
    ListenerFailed {
        /// Description of the failure.
        error: String,
    },
}

struct ObservedPrepare {
    session_id: String,
    lifecycle: Arc<PrepareLifecycle>,
}

struct ObservedActive {
    session_id: String,
    lifecycle: Arc<ActiveSessionLifecycle>,
}

pub struct RsHttpServer {
    instance: Arc<ServerInstance>,
    event_rx: Mutex<Option<mpsc::Receiver<ServerEventV2>>>,
    pending_decision: Mutex<Option<(String, oneshot::Sender<PrepareUploadDecisionV2>)>>,
    observed_prepare: Mutex<Option<ObservedPrepare>>,
    observed_active: Mutex<Option<ObservedActive>>,
    pending_uploads: Mutex<HashMap<(String, String, String), oneshot::Sender<FileUploadTarget>>>,
    pending_publications:
        Mutex<HashMap<(String, String, String), oneshot::Sender<Result<(), String>>>>,
    web_event_rx: Mutex<Option<mpsc::Receiver<WebDownloadEvent>>>,
    inline_downloads: HashMap<String, Bytes>,
    pending_download_decisions: Mutex<HashMap<String, oneshot::Sender<bool>>>,
    pending_downloads: Mutex<HashMap<(String, String), oneshot::Sender<FileContent>>>,
    internal_event_rx: Mutex<Option<mpsc::Receiver<InternalEvent>>>,
}

/// The stoppable part of a running server, shared between [RsHttpServer] and
/// [RUNNING_SERVER] so that a leftover instance can be stopped without its
/// Dart owner.
struct ServerInstance {
    handle: localsend::http::server::ServerHandle,
    stop_tx: Mutex<Option<oneshot::Sender<()>>>,
    stopped: CancellationToken,
}

impl ServerInstance {
    /// Stops the server and waits until the listeners are closed, so the port
    /// can be bound again. Does nothing when already stopped.
    async fn stop(self: &Arc<Self>) {
        if let Some(stop_tx) = self.stop_tx.lock().await.take() {
            let instance = self.clone();
            // One owner joins the real listener termination even if an
            // individual FFI caller stops waiting. All later stop callers
            // wait on the same completion signal.
            tokio::spawn(async move {
                let _ = stop_tx.send(());
                instance.handle.wait_stopped().await;
                instance.stopped.cancel();
            });
        }
        self.stopped.cancelled().await;
    }
}

/// The most recently started server. A Flutter hot restart kills all Dart
/// isolates without stopping the Rust server task, which would keep the port
/// bound forever; [start_server] stops such a leftover instance before
/// binding again.
static RUNNING_SERVER: Mutex<Option<Arc<ServerInstance>>> = Mutex::const_new(None);

/// Configuration for the pages served to browsers. Always part of the server
/// configuration: even with web share disabled ([WebMode::Disabled]), the
/// server serves the 403 page at `/`.
pub struct WebParams {
    /// What is served at `/` and which browser-facing API is active.
    pub mode: WebMode,

    /// Memory-only sources keyed by offered file ID. Never sent as metadata.
    pub inline_downloads: Option<HashMap<String, Vec<u8>>>,

    /// Translations for the web pages, served via `/i18n.json`.
    pub i18n: WebI18n,

    /// Custom HTML pages replacing the embedded web pages.
    /// Pages left `null` are served from the assets embedded at compile time.
    pub pages: WebPages,
}

/// What is served at `/` and which browser-facing API is active.
/// The modes are mutually exclusive: only one page can live at `/`.
pub enum WebMode {
    /// No web share active: `/` serves the 403 page and client certificates
    /// are mandatory under TLS, so the 403 page is effectively only reachable
    /// when encryption is off.
    Disabled,

    /// Web download: the download page and the download API, offering files for
    /// download by web browsers.
    ///
    /// Web download can be enabled independently of the v2 protocol endpoints.
    Download {
        /// The metadata of the files offered for download, mapped by file ID.
        /// The content is requested per download via [RsServerEvent::WebFileDownload].
        files: HashMap<String, FileDto>,

        /// Optional PIN that web clients must provide via the `pin` query parameter.
        pin: Option<String>,
    },

    /// The upload page: web browsers upload files via the v2
    /// `prepare-upload`/`upload` endpoints.
    Upload,
}

/// Starts the HTTP server on the given port (IPv4 and IPv6).
/// The server runs until [RsHttpServer::stop] is called.
///
/// [web] configures the pages served to browsers: [WebParams::mode] selects
/// the download page ([WebMode::Download], so web browsers can download the
/// offered files), the upload page ([WebMode::Upload]) or no web share at all
/// ([WebMode::Disabled], serving the 403 page).
///
/// Passing [show_token] enables the internal `show` endpoint that lets another
/// application instance request this one to show itself (emitted as
/// [RsServerEvent::Show]). The token guards the endpoint against other clients.
///
/// Events are received by listening to [RsHttpServer::listen].
pub async fn start_server(
    port: u16,
    tls: Option<TlsConfig>,
    alias: String,
    version: String,
    device_model: Option<String>,
    device_type: Option<DeviceType>,
    fingerprint: String,
    pin: Option<String>,
    verify_checksums: bool,
    web: WebParams,
    show_token: Option<String>,
    loopback_only: Option<bool>,
) -> anyhow::Result<RsHttpServer> {
    let mut inline_downloads = HashMap::new();
    for (id, data) in web.inline_downloads.unwrap_or_default() {
        let WebMode::Download { files, .. } = &web.mode else {
            anyhow::bail!("Inline content requires a download offer");
        };
        let Some(file) = files.get(&id) else {
            anyhow::bail!("Inline content is not part of the offer");
        };
        if file.id != id || file.size != data.len() as u64 {
            anyhow::bail!("Inline content does not match the offered file");
        }
        inline_downloads.insert(id, Bytes::from(data));
    }

    // Stop a server left over from before a hot restart (its Dart owner died
    // without calling stop)
    let mut running_server = RUNNING_SERVER.lock().await;
    if let Some(previous) = running_server.take() {
        previous.stop().await;
    }

    let (event_tx, event_rx) = mpsc::channel::<ServerEventV2>(16);
    let (stop_tx, stop_rx) = oneshot::channel::<()>();

    let (web_mode, web_event_rx) = match web.mode {
        WebMode::Disabled => (CoreWebMode::Disabled, None),
        WebMode::Download { files, pin } => {
            let (web_event_tx, web_event_rx) = mpsc::channel::<WebDownloadEvent>(16);
            let mode = CoreWebMode::Download(WebDownloadConfig {
                files,
                pin,
                event_tx: web_event_tx,
            });
            (mode, Some(web_event_rx))
        }
        WebMode::Upload => (CoreWebMode::Upload, None),
    };
    let web_config = WebConfig {
        mode: web_mode,
        i18n: web.i18n,
        pages: web.pages,
    };

    let (internal_config, internal_event_rx) = match show_token {
        Some(show_token) => {
            let (internal_event_tx, internal_event_rx) = mpsc::channel::<InternalEvent>(16);
            let config = InternalConfig {
                show_token,
                event_tx: internal_event_tx,
            };
            (Some(config), Some(internal_event_rx))
        }
        None => (None, None),
    };

    let info = ClientInfo {
        alias,
        version,
        device_model,
        device_type,
        token: fingerprint,
    };
    let config = Some(ServerConfigV2 {
        pin,
        verify_checksums,
        event_tx,
        receive_timeouts: Default::default(),
    });
    let handle = if loopback_only == Some(true) {
        localsend::http::server::start_loopback(
            port,
            tls,
            info,
            internal_config,
            config,
            web_config,
            stop_rx,
        )
        .await?
    } else {
        localsend::http::server::start_with_port(
            port,
            tls,
            info,
            internal_config,
            config,
            web_config,
            stop_rx,
        )
        .await?
    };

    let instance = Arc::new(ServerInstance {
        handle,
        stop_tx: Mutex::new(Some(stop_tx)),
        stopped: CancellationToken::new(),
    });
    *running_server = Some(instance.clone());

    Ok(RsHttpServer {
        instance,
        event_rx: Mutex::new(Some(event_rx)),
        pending_decision: Mutex::new(None),
        observed_prepare: Mutex::new(None),
        observed_active: Mutex::new(None),
        pending_uploads: Mutex::new(HashMap::new()),
        pending_publications: Mutex::new(HashMap::new()),
        web_event_rx: Mutex::new(web_event_rx),
        inline_downloads,
        pending_download_decisions: Mutex::new(HashMap::new()),
        pending_downloads: Mutex::new(HashMap::new()),
        internal_event_rx: Mutex::new(internal_event_rx),
    })
}

impl RsHttpServer {
    /// Emits server events until the server is stopped.
    /// Can only be listened to once.
    ///
    /// The v2 protocol, the web download (download API), and the internal endpoint
    /// events are all emitted on the same stream.
    ///
    /// Also returns when the Dart side of the stream is gone (e.g. after a
    /// hot restart), so this call does not keep the server alive forever.
    pub async fn listen(&self, sink: StreamSink<RsServerEvent>) {
        if !self
            .listen_with(|event| sink.add(event).map_err(|_| ()))
            .await
        {
            let _ = sink.add_error(anyhow::anyhow!("Server events already listened to"));
        }
    }

    /// Same event consumer as production, with an explicit presentation port
    /// so deterministic loopback tests can observe real routing without Dart.
    async fn listen_with(&self, mut emit: impl FnMut(RsServerEvent) -> Result<(), ()>) -> bool {
        let Some(mut event_rx) = self.event_rx.lock().await.take() else {
            return false;
        };
        let mut web_event_rx = self.web_event_rx.lock().await.take();
        let mut internal_event_rx = self.internal_event_rx.lock().await.take();

        let mut v2_open = true;
        let mut sink_failed = false;
        loop {
            if self.instance.stopped.is_cancelled() {
                break;
            }
            if !self.reconcile_prepare(&mut emit).await || !self.reconcile_active(&mut emit).await {
                sink_failed = true;
                break;
            }
            let sink_open = tokio::select! {
                _ = self.wait_prepare_outcome() => true,
                _ = self.wait_active_outcome() => true,
                // ServerHandle itself retains event senders. Stopping the
                // port is not sufficient to close this stream by channel
                // exhaustion; explicitly close its own generation listener.
                _ = self.instance.stopped.cancelled() => break,
                event = event_rx.recv(), if v2_open => {
                    match event {
                        Some(event) => self.handle_server_event(&mut emit, event).await,
                        None => {
                            v2_open = false;
                            true
                        }
                    }
                }
                event = recv_opt(&mut web_event_rx) => {
                    match event {
                        Some(event) => self.handle_web_event(&mut emit, event).await,
                        None => {
                            web_event_rx = None;
                            true
                        }
                    }
                }
                event = recv_opt(&mut internal_event_rx) => {
                    match event {
                        Some(InternalEvent::Show { args }) => {
                            emit(RsServerEvent::Show { args }).is_ok()
                        }
                        None => {
                            internal_event_rx = None;
                            true
                        }
                    }
                }
            };

            // The Dart listener is gone; the remaining events have no receiver.
            if !sink_open {
                sink_failed = true;
                break;
            }

            if !v2_open
                && web_event_rx.is_none()
                && internal_event_rx.is_none()
                && self.observed_prepare.lock().await.is_none()
                && self.observed_active.lock().await.is_none()
            {
                break;
            }
        }
        // Stop can win the select after the HTTP thread committed an inline
        // delivery. Its slot is already empty and no file event will follow.
        // Reconcile the exact observed decision once before closing the sink.
        if !sink_failed && self.instance.stopped.is_cancelled() {
            sink_failed = !self.reconcile_prepare(&mut emit).await;
        }
        // This handle's event stream is single-use. If delivery failed,
        // nobody can safely present another request on this listener.
        // Retire the exact server; retain any failed authority and granted
        // publication handles without reporting a synthetic terminal.
        if sink_failed {
            self.instance.stop().await;
        }
        true
    }

    async fn wait_prepare_outcome(&self) {
        let lifecycle = self
            .observed_prepare
            .lock()
            .await
            .as_ref()
            .map(|request| request.lifecycle.clone());
        if let Some(lifecycle) = lifecycle {
            lifecycle.wait_for_settlement().await;
        } else {
            std::future::pending::<()>().await;
        }
    }

    async fn wait_active_outcome(&self) {
        let lifecycle = self
            .observed_active
            .lock()
            .await
            .as_ref()
            .map(|session| session.lifecycle.clone());
        if let Some(lifecycle) = lifecycle {
            lifecycle.wait_for_settlement().await;
        } else {
            std::future::pending::<()>().await;
        }
    }

    async fn clear_pending_decision(&self, session_id: &str) {
        let mut pending = self.pending_decision.lock().await;
        if pending.as_ref().is_some_and(|(id, _)| id == session_id) {
            *pending = None;
        }
    }

    /// The exact request remains observed until native settlement, even
    /// after Dart consumes or unsuccessfully answers its oneshot responder.
    /// Reconcile before a replacement prompt and independently of the main
    /// event queue. Only a successfully emitted terminal claims notification.
    async fn reconcile_prepare(
        &self,
        emit: &mut impl FnMut(RsServerEvent) -> Result<(), ()>,
    ) -> bool {
        let mut observed = self.observed_prepare.lock().await;
        let Some(request) = observed.as_ref() else {
            return true;
        };
        let outcome = request.lifecycle.outcome();
        if outcome == PrepareOutcome::AwaitingDecision {
            return true;
        }
        let session_id = request.session_id.clone();
        if matches!(outcome, PrepareOutcome::Expired | PrepareOutcome::Aborted) {
            let delivered = request.lifecycle.deliver_terminal_once(|| {
                let event = if outcome == PrepareOutcome::Expired {
                    RsServerEvent::SessionEnd {
                        session_id: session_id.clone(),
                        reason: SessionEndReasonV2::Expired,
                    }
                } else {
                    RsServerEvent::PrepareUploadAborted {
                        session_id: session_id.clone(),
                    }
                };
                emit(event).is_ok()
            });
            if !delivered {
                return false;
            }
        }
        if outcome == PrepareOutcome::Accepted {
            if let Some(lifecycle) = request.lifecycle.active_session() {
                let mut active = self.observed_active.lock().await;
                if active.is_some() {
                    // The preceding session must settle before a new prepare
                    // is presented. Never overwrite a retained observation.
                    tracing::warn!("Unexpected overlapping accepted receive session");
                    return false;
                }
                *active = Some(ObservedActive {
                    session_id: session_id.clone(),
                    lifecycle,
                });
            } else {
                // The slot committed a complete inline message (HTTP 204).
                // No file upload follows it. Settle before presenting another
                // offer, using this exact observation even under backpressure.
                if emit(RsServerEvent::SessionEnd {
                    session_id: session_id.clone(),
                    reason: SessionEndReasonV2::Finished,
                })
                .is_err()
                {
                    return false;
                }
            }
        }
        *observed = None;
        drop(observed);
        self.clear_pending_decision(&session_id).await;
        true
    }

    /// Reconcile the actual accepted session before another prepare can be
    /// visible. The queue copy is optional; a failed sink retains authority
    /// and returns false (the listener exits instead of waiting indefinitely).
    async fn reconcile_active(
        &self,
        emit: &mut impl FnMut(RsServerEvent) -> Result<(), ()>,
    ) -> bool {
        let mut observed = self.observed_active.lock().await;
        let Some(session) = observed.as_ref() else {
            return true;
        };
        let session_id = session.session_id.clone();
        match session.lifecycle.outcome() {
            ActiveSessionOutcome::Receiving => return true,
            ActiveSessionOutcome::Ended(reason) => {
                if !session.lifecycle.deliver_terminal_once(|| {
                    emit(RsServerEvent::SessionEnd {
                        session_id: session_id.clone(),
                        reason,
                    })
                    .is_ok()
                }) {
                    return false;
                }
            }
            ActiveSessionOutcome::RetiredLocally => {}
        }
        *observed = None;
        drop(observed);
        self.clear_pending_decision(&session_id).await;
        self.pending_uploads
            .lock()
            .await
            .retain(|(sid, _, _), _| sid != &session_id);
        // An irrevocable publication is never discarded just because an
        // observation ends. Native retirement means its channels are closed
        // or acknowledged; keep any still-live handle conservatively.
        self.pending_publications
            .lock()
            .await
            .retain(|_, tx| !tx.is_closed());
        true
    }

    async fn reconcile_matching_active(
        &self,
        emit: &mut impl FnMut(RsServerEvent) -> Result<(), ()>,
        session_id: &str,
        lifecycle: &Arc<ActiveSessionLifecycle>,
    ) -> bool {
        let matches = self
            .observed_active
            .lock()
            .await
            .as_ref()
            .is_some_and(|session| {
                session.session_id == session_id && Arc::ptr_eq(&session.lifecycle, lifecycle)
            });
        if matches {
            self.reconcile_active(emit).await
        } else {
            true
        }
    }

    async fn reconcile_matching_prepare(
        &self,
        emit: &mut impl FnMut(RsServerEvent) -> Result<(), ()>,
        session_id: &str,
        lifecycle: &Arc<PrepareLifecycle>,
    ) -> bool {
        let matches = self
            .observed_prepare
            .lock()
            .await
            .as_ref()
            .is_some_and(|request| {
                request.session_id == session_id && Arc::ptr_eq(&request.lifecycle, lifecycle)
            });
        if matches {
            self.reconcile_prepare(emit).await
        } else {
            true
        }
    }

    /// Returns whether the sink is still open.
    async fn handle_server_event(
        &self,
        emit: &mut impl FnMut(RsServerEvent) -> Result<(), ()>,
        event: ServerEventV2,
    ) -> bool {
        // Settlement is authoritative before any replacement B or late
        // attempt is forwarded, regardless of the order of queue copies.
        if !self.reconcile_prepare(emit).await || !self.reconcile_active(emit).await {
            return false;
        }
        match event {
            ServerEventV2::Register { ip, info } => emit(RsServerEvent::Register {
                ip: ip.to_string(),
                info,
            })
            .is_ok(),
            ServerEventV2::PrepareUpload {
                session_id,
                ip,
                info,
                sender_fingerprint,
                files,
                decision_tx,
                lifecycle,
            } => {
                if decision_tx.is_closed()
                    || lifecycle.outcome() != PrepareOutcome::AwaitingDecision
                {
                    // No prompt was presented for this dead queued request.
                    // Its terminal token must not be claimed on its behalf.
                    return true;
                }
                if self.observed_prepare.lock().await.is_some()
                    || self.observed_active.lock().await.is_some()
                {
                    // Native allows only one pending request. Never replace
                    // an unresolved observation with a different responder.
                    tracing::warn!("Unexpected overlapping pending prepare");
                    return true;
                }
                *self.pending_decision.lock().await = Some((session_id.clone(), decision_tx));
                let delivered = emit(RsServerEvent::PrepareUpload {
                    session_id: session_id.clone(),
                    ip: ip.to_string(),
                    info,
                    sender_fingerprint,
                    files,
                })
                .is_ok();
                if delivered {
                    *self.observed_prepare.lock().await = Some(ObservedPrepare {
                        session_id,
                        lifecycle,
                    });
                } else {
                    self.clear_pending_decision(&session_id).await;
                }
                delivered
            }
            ServerEventV2::FileUpload {
                session_id,
                file_id,
                attempt_id,
                file,
                target_tx,
            } => {
                let current = self
                    .observed_active
                    .lock()
                    .await
                    .as_ref()
                    .is_some_and(|session| {
                        session.session_id == session_id
                            && session.lifecycle.outcome() == ActiveSessionOutcome::Receiving
                    });
                if !current || target_tx.is_closed() {
                    // A stale queued target must not allocate app storage
                    // after its exact active session/attempt has retired.
                    return true;
                }
                {
                    let mut pending = self.pending_uploads.lock().await;
                    pending.retain(|_, tx| !tx.is_closed());
                    pending.insert(
                        (session_id.clone(), file_id.clone(), attempt_id.clone()),
                        target_tx,
                    );
                }
                self.pending_publications
                    .lock()
                    .await
                    .retain(|_, tx| !tx.is_closed());
                emit(RsServerEvent::FileUpload {
                    session_id,
                    file_id,
                    attempt_id,
                    file,
                })
                .is_ok()
            }
            ServerEventV2::SessionEnd {
                session_id,
                authority,
                ..
            } => match authority {
                SessionEndAuthority::Pending(lifecycle) => {
                    self.reconcile_matching_prepare(emit, &session_id, &lifecycle)
                        .await
                }
                SessionEndAuthority::Active(lifecycle) => {
                    self.reconcile_matching_active(emit, &session_id, &lifecycle)
                        .await
                }
            },
            ServerEventV2::PrepareUploadAborted {
                session_id,
                lifecycle,
            } => {
                self.reconcile_matching_prepare(emit, &session_id, &lifecycle)
                    .await
            }
            ServerEventV2::CancelReceived { ip, session_id } => {
                emit(RsServerEvent::CancelReceived {
                    ip: ip.to_string(),
                    session_id,
                })
                .is_ok()
            }
            ServerEventV2::ListenerFailed { error } => {
                emit(RsServerEvent::ListenerFailed { error }).is_ok()
            }
        }
    }

    /// Returns whether the sink is still open.
    async fn handle_web_event(
        &self,
        emit: &mut impl FnMut(RsServerEvent) -> Result<(), ()>,
        event: WebDownloadEvent,
    ) -> bool {
        match event {
            WebDownloadEvent::PrepareDownload {
                ip,
                session_id,
                user_agent,
                decision_tx,
            } => {
                self.pending_download_decisions
                    .lock()
                    .await
                    .insert(session_id.clone(), decision_tx);
                emit(RsServerEvent::WebPrepareDownload {
                    ip: ip.to_string(),
                    session_id,
                    user_agent,
                })
                .is_ok()
            }
            WebDownloadEvent::PrepareDownloadAborted { session_id } => {
                self.pending_download_decisions
                    .lock()
                    .await
                    .remove(&session_id);
                emit(RsServerEvent::WebPrepareDownloadAborted { session_id }).is_ok()
            }
            WebDownloadEvent::FileDownload {
                session_id,
                file_id,
                file,
                content_tx,
            } => {
                if let Some(bytes) = self.inline_downloads.get(&file_id) {
                    // Each accepted download borrows the server's immutable buffer.
                    // A disconnected browser must not terminate the event loop.
                    let (tx, rx) = mpsc::channel(1);
                    let _ = tx.try_send(bytes.clone());
                    drop(tx);
                    let _ = content_tx.send(FileContent::Stream(rx));
                    return true;
                }
                self.pending_downloads
                    .lock()
                    .await
                    .insert((session_id.clone(), file_id.clone()), content_tx);
                emit(RsServerEvent::WebFileDownload {
                    session_id,
                    file_id,
                    file,
                })
                .is_ok()
            }
        }
    }

    /// Answers the pending [RsServerEvent::PrepareUpload] event for this session only.
    ///
    /// Passing the accepted file IDs (a subset of the offered files) accepts the request.
    /// Passing `None` declines the request.
    pub async fn respond_prepare_upload(
        &self,
        session_id: String,
        accepted_file_ids: Option<Vec<String>>,
    ) -> anyhow::Result<()> {
        let decision_tx = {
            let mut pending = self.pending_decision.lock().await;
            if !pending.as_ref().is_some_and(|(id, _)| id == &session_id) {
                return Err(anyhow::anyhow!(
                    "No matching pending prepare-upload request"
                ));
            }
            pending.take().expect("matching responder").1
        };

        let decision = match accepted_file_ids {
            Some(ids) => PrepareUploadDecisionV2::Accept(ids.into_iter().collect()),
            None => PrepareUploadDecisionV2::Decline,
        };

        decision_tx
            .send(decision)
            .map_err(|_| anyhow::anyhow!("Prepare-upload request already ended"))?;

        Ok(())
    }

    /// Answers the pending [RsServerEvent::FileUpload] event with the target
    /// the file should be saved to (either a path or a file descriptor)
    /// and waits until the validated write has been granted publication.
    /// The app must then publish its target and call [RsHttpServer::ack_file_publication].
    /// A successful write stream is not a successful HTTP upload response.
    ///
    /// Progress is followed by a single grant or typed failure. FRB discards
    /// the returned Result of functions taking a StreamSink. This entry point
    /// has a distinct name so FRB can reject the old progress-only ABI.
    ///
    /// Timestamps provided in the sender's file metadata are applied to the
    /// written file by the server.
    pub async fn respond_file_upload_with_result(
        &self,
        sink: StreamSink<RsReceiveEvent>,
        session_id: String,
        file_id: String,
        attempt_id: String,
        path: Option<String>,
        file_descriptor: Option<i32>,
        journal: Option<JournalStage>,
        file_size: u64,
    ) {
        let (progress_tx, mut progress_rx) = mpsc::channel::<u64>(16);
        let progress = async {
            let mut last_emit = None::<std::time::Instant>;
            while let Some(written) = progress_rx.recv().await {
                let now = std::time::Instant::now();
                let is_final = written >= file_size;
                if !is_final {
                    if let Some(last) = last_emit {
                        if now.duration_since(last) < std::time::Duration::from_millis(20) {
                            continue;
                        }
                    }
                }
                last_emit = Some(now);
                let progress = if file_size == 0 {
                    1.0
                } else {
                    (written as f64 / file_size as f64).min(1.0)
                };
                let _ = sink.add(RsReceiveEvent::Progress { progress });
            }
        };
        let write = async {
            let (result_tx, result_rx) = oneshot::channel::<ReceiveResult>();
            let (publication_tx, publication_rx) = oneshot::channel::<Result<(), String>>();
            let key = (session_id, file_id, attempt_id);
            let pending = self.pending_uploads.lock().await.remove(&key);
            let target = match journal {
                Some(stage) if file_descriptor.is_none() => {
                    if pending.as_ref().is_none_or(|tx| tx.is_closed()) {
                        return Err(anyhow::anyhow!("No pending file upload for this attempt"));
                    }
                    anyhow::ensure!(path.is_none(), "Ambiguous upload target");
                    let file = tokio::task::spawn_blocking(move || {
                        receive_journal::open_writer(&stage, file_size)
                    })
                    .await??;
                    FileUploadTarget::Open {
                        file,
                        result_tx,
                        progress_tx: Some(progress_tx),
                        publication_rx: Some(publication_rx),
                    }
                }
                other => {
                    // Even a cancelled or malformed handoff transfers FD ownership.
                    let target = resolve_upload_target(
                        path,
                        file_descriptor,
                        result_tx,
                        progress_tx,
                        publication_rx,
                    )?;
                    anyhow::ensure!(other.is_none(), "Ambiguous upload target");
                    target
                }
            };
            let Some(target_tx) = pending else {
                return Err(anyhow::anyhow!("No pending file upload for this attempt"));
            };

            target_tx
                .send(target)
                .map_err(|_| anyhow::anyhow!("Upload request already ended"))?;

            let result = writer_outcome(result_rx).await;
            if result.is_ok() {
                // A grant is irrevocable: even if the coordinator's
                // deadline elapsed, the app must keep this verified copy.
                // Sending the late result will fail, not delete the data.
                let mut pending = self.pending_publications.lock().await;
                pending.retain(|_, tx| !tx.is_closed());
                if !publication_tx.is_closed() {
                    pending.insert(key, publication_tx);
                }
            }
            Ok(result)
        };
        // Release and drain the progress sender before the terminal event.
        // A late buffered tick must never follow a failure or grant.
        let (result, ()) = tokio::join!(write, progress);
        let terminal = match result {
            Ok(Ok(())) => RsReceiveEvent::Granted,
            Ok(Err(error)) => error.into(),
            Err(error) => ReceiveError::Failed(error.to_string()).into(),
        };
        let _ = sink.add(terminal);
    }

    /// Reports the actual result of publication for the exact granted attempt.
    /// Passing None as error means the destination has been published.
    /// A stale, duplicate or expired ack cannot complete another attempt.
    pub async fn ack_file_publication(
        &self,
        session_id: String,
        file_id: String,
        attempt_id: String,
        error: Option<String>,
    ) -> anyhow::Result<()> {
        let Some(tx) = self
            .pending_publications
            .lock()
            .await
            .remove(&(session_id, file_id, attempt_id))
        else {
            return Err(anyhow::anyhow!("No matching publication acknowledgement"));
        };
        tx.send(error.map_or(Ok(()), Err))
            .map_err(|_| anyhow::anyhow!("Publication acknowledgement expired"))?;
        Ok(())
    }

    /// Fails the pending [RsServerEvent::FileUpload] event, e.g. because
    /// the application failed to prepare a save target for the file.
    ///
    /// The upload request fails with an error response and the file is marked
    /// as failed. Does nothing if the upload was already answered.
    pub async fn fail_file_upload(&self, session_id: String, file_id: String, attempt_id: String) {
        // Dropping the exact responder fails the request waiting for the target.
        self.pending_uploads
            .lock()
            .await
            .remove(&(session_id, file_id, attempt_id));
    }

    /// Answers the pending [RsServerEvent::WebPrepareDownload] event.
    ///
    /// Passing `true` accepts the download request, `false` declines it.
    pub async fn respond_prepare_download(
        &self,
        session_id: String,
        accept: bool,
    ) -> anyhow::Result<()> {
        // A tap can cross the browser disconnect or the deadline. In either
        // case the abort event retires this prompt, even after a late tap.
        if let Some(decision_tx) = self
            .pending_download_decisions
            .lock()
            .await
            .remove(&session_id)
        {
            let _ = decision_tx.send(accept);
        }
        Ok(())
    }

    /// Answers the pending [RsServerEvent::WebFileDownload] event with the source
    /// the file content should be read from (either a path or a file descriptor).
    ///
    /// The server reads the content and streams it to the web client.
    pub async fn respond_file_download(
        &self,
        session_id: String,
        file_id: String,
        path: Option<String>,
        file_descriptor: Option<i32>,
    ) -> anyhow::Result<()> {
        let Some(content_tx) = self
            .pending_downloads
            .lock()
            .await
            .remove(&(session_id, file_id))
        else {
            return Err(anyhow::anyhow!("No pending file download for this file"));
        };

        let content = resolve_file_content(path, file_descriptor)?;

        content_tx
            .send(content)
            .map_err(|_| anyhow::anyhow!("Download request already ended"))?;

        Ok(())
    }

    /// Fails the pending [RsServerEvent::WebFileDownload] event, e.g. because
    /// the application failed to resolve a source for the file content.
    ///
    /// The download request fails with an error response.
    /// Does nothing if the download was already answered.
    pub async fn fail_file_download(&self, session_id: String, file_id: String) {
        // Dropping the responder fails the request waiting for the content.
        self.pending_downloads
            .lock()
            .await
            .remove(&(session_id, file_id));
    }

    /// Cancels the active upload session, e.g. because the user aborted the
    /// transfer on the receiving side.
    ///
    /// In-flight uploads are signalled to stop; new uploads fail and
    /// a new session can be created.
    /// No [RsServerEvent::SessionEnd] is emitted: the application initiated
    /// the cancellation itself.
    pub async fn cancel_session(&self, session_id: String) {
        self.instance.handle.cancel_v2_session(&session_id).await;
        {
            let mut pending = self.pending_decision.lock().await;
            if pending.as_ref().is_some_and(|(id, _)| id == &session_id) {
                *pending = None;
            }
        }

        // Drop unanswered upload responders of this session so their requests
        // fail instead of waiting for a target forever.
        self.pending_uploads
            .lock()
            .await
            .retain(|(sid, _, _), _| sid != &session_id);
        // Do not discard a granted publication: it may complete after the
        // local UI has closed. Only remove obsolete, already-closed channels.
        self.pending_publications
            .lock()
            .await
            .retain(|_, tx| !tx.is_closed());
    }

    /// Stops the server.
    /// Returns after the listeners are closed, so the port can be bound again.
    pub async fn stop(&self) {
        self.instance.stop().await;

        let mut running_server = RUNNING_SERVER.lock().await;
        if running_server
            .as_ref()
            .is_some_and(|running| Arc::ptr_eq(running, &self.instance))
        {
            *running_server = None;
        }
    }
}

/// Receives the next event from an optional channel, or pends forever when the
/// channel is absent (i.e. that feature is disabled).
async fn recv_opt<T>(rx: &mut Option<mpsc::Receiver<T>>) -> Option<T> {
    match rx {
        Some(rx) => rx.recv().await,
        None => std::future::pending::<Option<T>>().await,
    }
}

fn resolve_upload_target(
    path: Option<String>,
    file_descriptor: Option<i32>,
    result_tx: oneshot::Sender<ReceiveResult>,
    progress_tx: mpsc::Sender<u64>,
    publication_rx: oneshot::Receiver<Result<(), String>>,
) -> anyhow::Result<FileUploadTarget> {
    match (path, file_descriptor) {
        (Some(path), None) => Ok(FileUploadTarget::Path {
            path: path.into(),
            result_tx,
            progress_tx: Some(progress_tx),
            publication_rx: Some(publication_rx),
        }),
        (None, Some(file_descriptor)) => {
            #[cfg(target_os = "android")]
            {
                use std::os::fd::FromRawFd;
                // SAFETY: the platform channel transfers ownership of this descriptor.
                let fd = unsafe { std::os::fd::OwnedFd::from_raw_fd(file_descriptor) };
                Ok(FileUploadTarget::Fd {
                    fd,
                    result_tx,
                    progress_tx: Some(progress_tx),
                    publication_rx: Some(publication_rx),
                })
            }
            #[cfg(not(target_os = "android"))]
            {
                let _ = (file_descriptor, result_tx, progress_tx, publication_rx);
                Err(anyhow::anyhow!(
                    "File descriptors are only supported on Android"
                ))
            }
        }
        _ => Err(anyhow::anyhow!(
            "Exactly one upload target must be provided"
        )),
    }
}

fn resolve_file_content(
    path: Option<String>,
    file_descriptor: Option<i32>,
) -> anyhow::Result<FileContent> {
    match (path, file_descriptor) {
        (Some(path), None) => Ok(FileContent::Path(path.into())),
        (None, Some(file_descriptor)) => {
            #[cfg(target_os = "android")]
            {
                Ok(FileContent::Fd(file_descriptor))
            }
            #[cfg(not(target_os = "android"))]
            {
                let _ = file_descriptor;
                Err(anyhow::anyhow!(
                    "File descriptors are only supported on Android"
                ))
            }
        }
        _ => Err(anyhow::anyhow!(
            "Exactly one download source must be provided"
        )),
    }
}

#[frb(mirror(WebI18n))]
pub struct _WebI18n {
    pub waiting: String,
    pub enter_pin: String,
    pub invalid_pin: String,
    pub too_many_attempts: String,
    pub rejected: String,
    pub upload_rejected: String,
    pub busy: String,
    pub files: String,
    pub file_name: String,
    pub size: String,
    pub drop_hint: String,
}

#[frb(mirror(WebPages))]
pub struct _WebPages {
    pub download_html: Option<String>,
    pub upload_html: Option<String>,
    pub error_403_html: Option<String>,
}

#[frb(mirror(TlsConfig))]
pub struct _TlsConfig {
    pub cert: String,
    pub private_key: String,
}

#[frb(mirror(RegisterDtoV2))]
pub struct _RegisterDtoV2 {
    pub alias: String,
    pub version: String,
    pub device_model: Option<String>,
    pub device_type: Option<DeviceType>,
    pub fingerprint: String,
    pub port: u16,
    pub protocol: ProtocolType,
    pub download: bool,
}

#[frb(mirror(SessionEndReasonV2))]
pub enum _SessionEndReasonV2 {
    Finished,
    Cancelled,
    Expired,
}

#[cfg(test)]
#[path = "server_prepare_delivery_tests.rs"]
mod prepare_delivery_tests;
