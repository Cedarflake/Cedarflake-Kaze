use crate::http::dto_v2::{
    InfoResponseDtoV2, PrepareUploadRequestDtoV2, PrepareUploadResponseDtoV2, RegisterDtoV2,
    RegisterResponseDtoV2,
};
use crate::http::server::common::collect_to_json::{
    CollectToJson, PREPARE_UPLOAD_BODY_LIMIT, SMALL_JSON_BODY_LIMIT,
};
use crate::http::server::common::error::AppError;
use crate::http::server::common::pin::check_pin;
use crate::http::server::common::query::parse_query;
use crate::http::server::common::response::{empty_body, BoxedBody, JsonResponse};
use crate::http::server::common::save::{
    FileTimestamps, FileUploadTarget, SaveResult, ValidatedSave,
};
use crate::http::server::common::session::{
    CancelledUploadSession, FileStatusV2, PendingSessionV2, SessionFileV2, SessionStateV2,
    UploadSessionV2,
};
use crate::http::server::PeerIp;
use crate::http::server::{common, AppState, RequestClientInfo, V2State};
use crate::model::discovery::PROTOCOL_VERSION_V2;
use crate::model::transfer::FileDto;
use crate::util::filename;
use hyper::body::Incoming;
use hyper::{Request, Response, StatusCode};
use std::collections::{HashMap, HashSet};
use std::sync::Arc;
use std::time::Duration;
use tokio::sync::{oneshot, Notify};
use tokio::time::Instant;
use tokio_util::sync::CancellationToken;
use uuid::Uuid;

/// Events emitted by the v2 HTTP server that must be handled by the application.
#[derive(Debug)]
pub enum ServerEventV2 {
    /// A device registered itself via `POST /api/localsend/v2/register`.
    ///
    /// On TLS, this event is only emitted when `info.fingerprint` matches the
    /// SHA-256 fingerprint of the client certificate verified during the mTLS
    /// handshake, so the fingerprint cannot be spoofed. Clients without a
    /// certificate are ignored.
    Register {
        /// The IP address of the remote device.
        ip: PeerIp,

        /// The device information sent by the remote device.
        info: RegisterDtoV2,
    },

    /// A sender requests to upload files via `POST /api/localsend/v2/prepare-upload`.
    ///
    /// The application must answer on `decision_tx`.
    /// Dropping `decision_tx` results in a 500 response.
    PrepareUpload {
        /// The session ID the upload session will have when the request is
        /// accepted. Pre-generated so the application can track the session
        /// consistently from the start.
        session_id: String,

        /// The IP address of the sender.
        ip: PeerIp,

        /// The device information of the sender.
        ///
        /// On TLS with a client certificate, `info.fingerprint` matches
        /// `sender_fingerprint` (up to case): the request is rejected
        /// otherwise. Without one, `info` is self-reported.
        info: RegisterDtoV2,

        /// The fingerprint identifying the sender. Use this instead of
        /// `info.fingerprint`, which is self-reported.
        ///
        /// On TLS, the SHA-256 fingerprint (uppercase hex) of the sender's
        /// client certificate verified during the mTLS handshake, so it cannot
        /// be spoofed. Without TLS, the self-reported `info.fingerprint`.
        ///
        /// `None` when the sender presented no client certificate on TLS (e.g. a
        /// browser while the web pages are served): the sender is anonymous and
        /// must not be treated as a known device.
        sender_fingerprint: Option<String>,

        /// The offered files, mapped by file ID.
        files: HashMap<String, FileDto>,

        /// Channel to send the decision (accept all, a subset, or decline).
        decision_tx: oneshot::Sender<PrepareUploadDecisionV2>,
    },

    /// An accepted file is being uploaded via `POST /api/localsend/v2/upload`.
    ///
    /// The application must answer on `target_tx` with where the file content
    /// should go (a stream to consume itself, a path, or a file descriptor).
    /// Dropping `target_tx` results in a 500 response.
    FileUpload {
        /// The session ID of the upload session.
        session_id: String,

        /// The ID of the file being uploaded.
        file_id: String,

        /// The unique receiver-generated upload attempt ID. A retry keeps the
        /// file ID and token, but never reuses its responder or publication ack.
        attempt_id: String,

        /// The metadata of the file being uploaded.
        file: FileDto,

        /// Channel to send the target the file content should be written to.
        target_tx: oneshot::Sender<FileUploadTarget>,
    },

    /// An upload session ended.
    SessionEnd {
        /// The session ID of the ended session.
        session_id: String,

        /// Why the session ended.
        reason: SessionEndReasonV2,
    },

    /// A prepare-upload request was aborted before a session was created,
    /// e.g. the sender disconnected while the application was still deciding.
    /// The `decision_tx` of the [ServerEventV2::PrepareUpload] with the same
    /// session ID is dead; answering it has no effect.
    PrepareUploadAborted {
        /// The session ID of the aborted prepare-upload request.
        session_id: String,
    },

    /// `POST /api/localsend/v2/cancel` was received for a session this server
    /// does not manage. This happens when the remote device cancels a transfer
    /// that this application is currently *sending* to it: the session ID is
    /// the one issued by the remote device during prepare-upload.
    ///
    /// The application must verify that `ip` matches the target of the
    /// send session before cancelling it.
    CancelReceived {
        /// The IP address of the remote device requesting the cancellation.
        ip: PeerIp,

        /// The session ID as known by the remote device.
        session_id: String,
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

/// The application's decision for a prepare-upload request.
#[derive(Debug)]
pub enum PrepareUploadDecisionV2 {
    /// Accept the given file IDs (a subset of the offered files).
    /// An empty set responds with 204 (no file transfer needed).
    Accept(HashSet<String>),

    /// Decline the request (403).
    Decline,
}

/// Why an upload session ended.
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
pub enum SessionEndReasonV2 {
    /// All accepted files reached a final state (finished or failed).
    Finished,

    /// The sender cancelled the session via `POST /api/localsend/v2/cancel`.
    Cancelled,

    /// An accepted session with no active attempt did not start its next upload.
    Expired,
}

pub(crate) async fn register(
    body: Incoming,
    state: AppState,
    client_info: RequestClientInfo,
) -> Result<JsonResponse<RegisterResponseDtoV2>, AppError> {
    let payload = body
        .collect_to_json::<RegisterDtoV2>(SMALL_JSON_BODY_LIMIT)
        .await?;

    // On TLS, only trust registrations whose claimed fingerprint is proven
    // by the client certificate of the mTLS handshake.
    let fingerprint_valid = match client_info.sender_fingerprint(&payload.fingerprint) {
        Some(fingerprint) => payload.fingerprint.eq_ignore_ascii_case(&fingerprint),
        None => false,
    };

    if let Some(v2) = &state.v2 {
        if fingerprint_valid {
            // Not awaited: registrations arrive in bursts (every device on the
            // network answers an announcement, and a peer scanning its subnet
            // registers with everyone), so the channel fills up easily. Waiting
            // would block this request handler — and every later one — until
            // the application catches up, which is what makes the device stop
            // answering `register` altogether.
            //
            // The event carries no responder, and peers repeat their
            // announcement, so a dropped registration is recoverable.
            if let Err(err) = v2.event_tx.try_send(ServerEventV2::Register {
                ip: client_info.ip,
                info: payload,
            }) {
                tracing::debug!("Dropped a register event: {err}");
            }
        } else {
            tracing::warn!(
                "Ignoring register from {}: claimed fingerprint is not proven by a client certificate",
                client_info.ip
            );
        }
    }

    let info = state.info.lock().await.clone();
    let download = state.web.share.download().is_some();

    Ok(JsonResponse {
        status: StatusCode::OK,
        body: RegisterResponseDtoV2 {
            alias: info.alias,
            version: PROTOCOL_VERSION_V2.to_string(),
            device_model: info.device_model,
            device_type: info.device_type,
            fingerprint: info.token,
            download,
        },
    })
}

pub(crate) async fn info(state: AppState) -> Result<JsonResponse<InfoResponseDtoV2>, AppError> {
    let info = state.info.lock().await.clone();
    let download = state.web.share.download().is_some();

    Ok(JsonResponse {
        status: StatusCode::OK,
        body: InfoResponseDtoV2 {
            alias: info.alias,
            version: PROTOCOL_VERSION_V2.to_string(),
            device_model: info.device_model,
            device_type: info.device_type,
            fingerprint: info.token,
            download,
        },
    })
}

pub(crate) async fn prepare_upload(
    req: Request<Incoming>,
    state: AppState,
    client_info: RequestClientInfo,
) -> Result<Response<BoxedBody>, AppError> {
    let v2 = require_v2(&state)?;
    let query = parse_query(req.uri().query());

    check_pin(
        v2.pin.as_deref(),
        &v2.pin_attempts,
        &query,
        client_info.ip.ip,
    )
    .await?;

    let mut payload = req
        .into_body()
        .collect_to_json::<PrepareUploadRequestDtoV2>(PREPARE_UPLOAD_BODY_LIMIT)
        .await?;

    if payload.files.is_empty() {
        return Err(AppError::BadRequest("No files provided".to_string()));
    }

    // Senders on macOS send NFD names (e.g. Korean as separate jamo). Normalize
    // once here so every consumer (UI, history, save path) sees NFC.
    for file in payload.files.values_mut() {
        file.file_name = filename::normalize(&file.file_name);
    }

    // Like `register`: a sender with a client certificate must claim the
    // fingerprint of that certificate, so that `info` cannot pass itself off
    // as another device. Plain HTTP and anonymous senders have nothing to
    // check the claim against.
    let sender_fingerprint = client_info.sender_fingerprint(&payload.info.fingerprint);
    if sender_fingerprint
        .as_deref()
        .is_some_and(|fingerprint| !payload.info.fingerprint.eq_ignore_ascii_case(fingerprint))
    {
        return Err(AppError::Message(
            StatusCode::FORBIDDEN,
            "Fingerprint does not match the client certificate".to_string(),
        ));
    }

    let session_id = Uuid::new_v4().to_string();
    let cancelled = CancellationToken::new();

    // Claim the single session slot.
    {
        let mut slot = v2.session.lock().await;
        if slot.is_some() {
            return Err(AppError::Message(
                StatusCode::CONFLICT,
                "Blocked by another session".to_string(),
            ));
        }
        *slot = Some(SessionStateV2::Pending(PendingSessionV2 {
            session_id: session_id.clone(),
            sender_ip: client_info.ip,
            cancel: cancelled.clone(),
        }));
    }

    // Frees the slot again if this request is aborted before a session is created.
    let mut pending_guard = PendingSessionGuard::new(v2.clone(), session_id.clone());

    let (decision_tx, decision_rx) = oneshot::channel();
    let event = ServerEventV2::PrepareUpload {
        session_id: session_id.clone(),
        ip: client_info.ip,
        info: payload.info,
        sender_fingerprint,
        files: payload.files.clone(),
        decision_tx,
    };
    if tokio::select! {
        biased;
        _ = cancelled.cancelled() => return Err(cancelled_prepare_error()),
        sent = v2.event_tx.send(event) => sent,
    }
    .is_err()
    {
        return Err(AppError::Status(StatusCode::INTERNAL_SERVER_ERROR));
    }

    // The sender may cancel the request while the application is deciding.
    // Returning with the guard still armed frees the slot and emits
    // [ServerEventV2::PrepareUploadAborted], like a dropped connection.
    let decision = tokio::select! {
        biased;
        _ = cancelled.cancelled() => return Err(cancelled_prepare_error()),
        decision = decision_rx => {
            decision.map_err(|_| AppError::Status(StatusCode::INTERNAL_SERVER_ERROR))?
        }
    };

    let accepted_ids = match decision {
        PrepareUploadDecisionV2::Decline => {
            pending_guard.complete(None).await?;
            return Err(AppError::Message(
                StatusCode::FORBIDDEN,
                "Rejected".to_string(),
            ));
        }
        PrepareUploadDecisionV2::Accept(ids) => ids,
    };

    let files: HashMap<String, SessionFileV2> = payload
        .files
        .into_iter()
        .filter(|(id, _)| accepted_ids.contains(id))
        .map(|(id, dto)| {
            let file = SessionFileV2 {
                dto,
                token: Uuid::new_v4().to_string(),
                status: FileStatusV2::Pending,
                attempts: 0,
                attempt_id: None,
            };
            (id, file)
        })
        .collect();

    if files.is_empty() {
        // Nothing to transfer.
        pending_guard.complete(None).await?;
        let mut res = Response::new(empty_body());
        *res.status_mut() = StatusCode::NO_CONTENT;
        return Ok(res);
    }

    let tokens: HashMap<String, String> = files
        .iter()
        .map(|(id, file)| (id.clone(), file.token.clone()))
        .collect();

    pending_guard.complete(Some(files)).await?;

    tracing::info!("Upload session created: {session_id}");

    Ok(JsonResponse {
        status: StatusCode::OK,
        body: PrepareUploadResponseDtoV2 {
            session_id,
            files: tokens,
        },
    }
    .into_response())
}

pub(crate) async fn upload(
    req: Request<Incoming>,
    state: AppState,
    client_info: RequestClientInfo,
) -> Result<Response<BoxedBody>, AppError> {
    let v2 = require_v2(&state)?;
    let query = parse_query(req.uri().query());

    let (Some(session_id), Some(file_id), Some(token)) = (
        query.get("sessionId"),
        query.get("fileId"),
        query.get("token"),
    ) else {
        return Err(AppError::Message(
            StatusCode::BAD_REQUEST,
            "Missing parameters".to_string(),
        ));
    };

    // Validate the request and mark the file as in progress.
    let attempt_id = Uuid::new_v4().to_string();
    let (file_dto, cancel) = {
        let mut slot = v2.session.lock().await;
        let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
            return Err(
                cancelled_or_invalid(&v2, session_id, client_info.ip, file_id, token).await,
            );
        };
        if session.session_id != *session_id || session.sender_ip != client_info.ip {
            return Err(
                cancelled_or_invalid(&v2, session_id, client_info.ip, file_id, token).await,
            );
        }
        let Some(file) = session.files.get_mut(file_id) else {
            return Err(invalid_token_error());
        };
        if file.token != *token {
            return Err(invalid_token_error());
        }
        if session.cancel.is_cancelled() {
            // This matching active slot can outlive its bounded tombstone
            // while a granted publication finishes. Token and IP are already
            // verified by the checks above.
            return Err(cancelled_upload_error());
        }
        if file.status != FileStatusV2::Pending {
            return Err(invalid_token_error());
        }
        file.status = FileStatusV2::InProgress;
        file.attempts = file.attempts.saturating_add(1);
        file.attempt_id = Some(attempt_id.clone());
        let dto = file.dto.clone();
        session.idle_deadline = None;
        session.changed.notify_one();
        (dto, session.cancel.clone())
    };

    // Marks the file as failed if this request is aborted mid-transfer.
    let mut upload_guard = UploadGuard::new(
        v2.clone(),
        session_id.clone(),
        file_id.clone(),
        attempt_id.clone(),
    );

    let file_size = file_dto.size;
    let expected_sha256 = match v2.verify_checksums {
        true => file_dto.sha256.clone(),
        false => None,
    };
    let timestamps = match &file_dto.metadata {
        Some(metadata) => FileTimestamps {
            modified: metadata.modified_time(),
            accessed: metadata.accessed_time(),
        },
        None => FileTimestamps::default(),
    };
    let (target_tx, target_rx) = oneshot::channel::<FileUploadTarget>();

    let event = ServerEventV2::FileUpload {
        session_id: session_id.clone(),
        file_id: file_id.clone(),
        attempt_id,
        file: file_dto,
        target_tx,
    };
    let sent = tokio::select! {
        biased;
        _ = cancel.cancelled() => return Err(cancelled_upload_error()),
        sent = v2.event_tx.send(event) => sent,
    };
    if sent.is_err() {
        upload_guard.finish(SaveResult::Failed).await;
        return Err(AppError::Status(StatusCode::INTERNAL_SERVER_ERROR));
    }

    let target = tokio::select! {
        biased;
        target = target_rx => target,
        _ = cancel.cancelled() => return Err(cancelled_upload_error()),
    };
    let Ok(target) = target else {
        upload_guard.finish(SaveResult::Failed).await;
        return Err(if cancel.is_cancelled() {
            cancelled_upload_error()
        } else {
            AppError::Status(StatusCode::INTERNAL_SERVER_ERROR)
        });
    };

    let validated = common::save::save_req_to_target(
        req,
        target,
        file_size,
        expected_sha256.as_deref(),
        timestamps,
        &cancel,
    )
    .await;

    // Once validation succeeds, the publication coordinator owns the attempt
    // until the actual app result. Hyper dropping the connection cannot drop
    // that coordinator or make the verified target eligible for deletion.
    let result = if validated.result == SaveResult::Success && validated.publication_rx.is_some() {
        tokio::spawn(publish_and_finalize(
            upload_guard,
            validated,
            PUBLICATION_TIMEOUT,
        ))
        .await
        .map_err(|_| AppError::Status(StatusCode::INTERNAL_SERVER_ERROR))??
    } else {
        let result = validated.result;
        drop(validated.report());
        upload_guard.finish(result).await;
        if cancel.is_cancelled() {
            return Err(cancelled_upload_error());
        }
        result
    };

    match result {
        SaveResult::Success => Ok(Response::new(empty_body())),
        SaveResult::Failed => Err(AppError::Status(StatusCode::INTERNAL_SERVER_ERROR)),
        SaveResult::HashMismatch => Err(AppError::Message(
            StatusCode::UNPROCESSABLE_ENTITY,
            "Checksum mismatch".to_string(),
        )),
    }
}

pub(crate) async fn cancel(
    req: Request<Incoming>,
    state: AppState,
    client_info: RequestClientInfo,
) -> Result<Response<BoxedBody>, AppError> {
    let v2 = require_v2(&state)?;
    let query = parse_query(req.uri().query());
    let session_id = query.get("sessionId");

    // A pending prepare-upload request: the sender does not know the session
    // ID yet (it is part of the response), so a cancel from the pending
    // sender's address is accepted without one.
    let pending_cancelled = {
        let slot = v2.session.lock().await;
        match slot.as_ref() {
            Some(SessionStateV2::Pending(pending))
                if pending.sender_ip == client_info.ip
                    && session_id.is_none_or(|id| *id == pending.session_id) =>
            {
                tracing::info!(
                    "Pending upload session cancelled by sender: {}",
                    pending.session_id
                );
                // The waiting prepare-upload handler frees the slot and
                // notifies the application.
                pending.cancel.cancel();
                true
            }
            _ => false,
        }
    };

    if pending_cancelled {
        return Ok(Response::new(empty_body()));
    }

    if let Some(session_id) = session_id {
        if cancel_active_session(&v2, session_id, Some(client_info.ip), true).await {
            tracing::info!("Upload session cancelled by sender: {session_id}");
        } else {
            // Not one of our upload sessions: the remote device may be
            // cancelling a transfer this application is sending to it.
            let _ = v2
                .event_tx
                .send(ServerEventV2::CancelReceived {
                    ip: client_info.ip,
                    session_id: session_id.clone(),
                })
                .await;
        }
    }

    Ok(Response::new(empty_body()))
}

fn require_v2(state: &AppState) -> Result<Arc<V2State>, AppError> {
    state
        .v2
        .clone()
        .ok_or(AppError::Status(StatusCode::NOT_FOUND))
}

fn cancelled_prepare_error() -> AppError {
    AppError::Message(StatusCode::FORBIDDEN, "Cancelled by sender".to_string())
}

// The upload response also carries cancellation when the reverse notification
// cannot reach the sender. Never return success for an aborted upload.
fn cancelled_upload_error() -> AppError {
    AppError::Message(StatusCode::GONE, "Upload cancelled by receiver".to_string())
}

async fn cancelled_or_invalid(
    v2: &V2State,
    session_id: &str,
    ip: PeerIp,
    file_id: &str,
    token: &str,
) -> AppError {
    let sessions = v2.cancelled_sessions.lock().await;
    match sessions
        .peek(session_id)
        .filter(|session| session.matches(ip, file_id, token))
    {
        Some(session) if session.expired => {
            AppError::Message(StatusCode::GONE, "Upload session expired".to_string())
        }
        Some(_) => cancelled_upload_error(),
        None => invalid_token_error(),
    }
}

fn invalid_token_error() -> AppError {
    AppError::Message(
        StatusCode::FORBIDDEN,
        "Invalid token or IP address".to_string(),
    )
}

/// Frees a claimed `Pending` session slot unless a session was created.
///
/// The cleanup also runs on drop so the slot is not leaked
/// when the request future is cancelled (e.g. the sender disconnected
/// while the application was still deciding).
struct PendingSessionGuard {
    v2: Arc<V2State>,
    session_id: String,
    armed: bool,
}

impl PendingSessionGuard {
    fn new(v2: Arc<V2State>, session_id: String) -> Self {
        Self {
            v2,
            session_id,
            armed: true,
        }
    }

    /// Commits a decision only while the matching pending session is still
    /// alive. Cancellation and this transition are serialized by the slot lock.
    async fn complete(
        &mut self,
        files: Option<HashMap<String, SessionFileV2>>,
    ) -> Result<(), AppError> {
        let mut slot = self.v2.session.lock().await;
        let Some(SessionStateV2::Pending(pending)) = slot.as_ref() else {
            return Err(cancelled_prepare_error());
        };
        if pending.session_id != self.session_id || pending.cancel.is_cancelled() {
            return Err(cancelled_prepare_error());
        }
        let changed = Arc::new(Notify::new());
        let accepted = files.is_some();
        *slot = files.map(|files| {
            SessionStateV2::Active(UploadSessionV2 {
                session_id: pending.session_id.clone(),
                sender_ip: pending.sender_ip,
                files,
                cancel: pending.cancel.clone(),
                idle_deadline: Some(Instant::now() + SESSION_IDLE_TIMEOUT),
                changed: changed.clone(),
                notify_cancel: false,
            })
        });
        self.armed = false;
        if accepted {
            tokio::spawn(watch_idle_session(
                self.v2.clone(),
                self.session_id.clone(),
                changed,
            ));
        }
        Ok(())
    }
}

impl Drop for PendingSessionGuard {
    fn drop(&mut self) {
        if !self.armed {
            return;
        }
        let v2 = self.v2.clone();
        let session_id = std::mem::take(&mut self.session_id);
        tokio::spawn(async move {
            clear_pending_session(&v2, &session_id).await;
            // The application may still be waiting for a decision; tell it
            // that answering is pointless now.
            let _ = v2
                .event_tx
                .send(ServerEventV2::PrepareUploadAborted { session_id })
                .await;
        });
    }
}

async fn clear_pending_session(v2: &V2State, session_id: &str) {
    let mut slot = v2.session.lock().await;
    if matches!(slot.as_ref(), Some(SessionStateV2::Pending(pending)) if pending.session_id == session_id)
    {
        *slot = None;
    }
}

/// Maximum time awaiting an actual publication result, never applied to a
/// body being received. Gallery publication can involve copying large files.
const PUBLICATION_TIMEOUT: Duration = Duration::from_secs(10 * 60);

/// Time available for the first upload or the next idle/retry upload.
/// An active body or a granted publication is not subject to this deadline.
const SESSION_IDLE_TIMEOUT: Duration = Duration::from_secs(120);

/// Emit the terminal event once, without hanging the HTTP handler or an
/// orphan reaper forever if the app's event consumer has gone away.
fn emit_session_end(v2: &V2State, session_id: &str, reason: SessionEndReasonV2) {
    // Do not suspend the handler between freeing the slot and handing the
    // terminal event to its consumer; dropping the handler then lost events.
    let event = ServerEventV2::SessionEnd {
        session_id: session_id.to_string(),
        reason,
    };
    if let Err(tokio::sync::mpsc::error::TrySendError::Full(event)) = v2.event_tx.try_send(event) {
        let event_tx = v2.event_tx.clone();
        tokio::spawn(async move {
            if tokio::time::timeout(Duration::from_secs(10), event_tx.send(event))
                .await
                .is_err()
            {
                tracing::warn!("Session end delivery timed out: {reason:?}");
            }
        });
    }
}

/// Cancel atomically with granting publication. Pending or ungranted attempts
/// cannot publish; their writer owns cleanup until it has closed its target.
/// Granted attempts keep the session slot until their ack or timeout.
pub(crate) async fn cancel_active_session(
    v2: &V2State,
    session_id: &str,
    sender: Option<PeerIp>,
    notify_app: bool,
) -> bool {
    let notify = {
        let mut slot = v2.session.lock().await;
        let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
            return false;
        };
        if session.session_id != session_id || sender.is_some_and(|ip| ip != session.sender_ip) {
            return false;
        }
        if session.cancel.is_cancelled() {
            return true;
        }
        v2.cancelled_sessions.lock().await.put(
            session.session_id.clone(),
            CancelledUploadSession::from_session(session),
        );
        session.cancel.cancel();
        session.changed.notify_one();
        session.notify_cancel = notify_app;
        session.idle_deadline = None;
        if session.has_publication() {
            for file in session.files.values_mut() {
                if matches!(
                    file.status,
                    FileStatusV2::Pending | FileStatusV2::InProgress
                ) {
                    file.status = FileStatusV2::Failed;
                    file.attempt_id = None;
                }
            }
            false
        } else {
            *slot = None;
            notify_app
        }
    };
    if notify {
        emit_session_end(v2, session_id, SessionEndReasonV2::Cancelled);
    }
    true
}

/// Watches only the exact accepted session. A notification (including one
/// sent before we await it) rechecks the deadline and active states.
async fn watch_idle_session(v2: Arc<V2State>, session_id: String, changed: Arc<Notify>) {
    loop {
        let deadline = {
            let mut slot = v2.session.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
                return;
            };
            if session.session_id != session_id || session.cancel.is_cancelled() {
                return;
            }
            if let Some(deadline) = session.idle_deadline {
                if deadline <= Instant::now() && !session.has_active_attempt() {
                    v2.cancelled_sessions.lock().await.put(
                        session_id.clone(),
                        CancelledUploadSession::expired_from_session(session),
                    );
                    session.cancel.cancel();
                    *slot = None;
                    drop(slot);
                    tracing::info!("Upload session expired while idle: {session_id}");
                    emit_session_end(&v2, &session_id, SessionEndReasonV2::Expired);
                    return;
                }
            }
            session
                .idle_deadline
                .filter(|_| !session.has_active_attempt())
        };
        tokio::select! {
            _ = changed.notified() => {},
            _ = v2.shutdown.cancelled() => return,
            _ = async {
                match deadline {
                    Some(deadline) => tokio::time::sleep_until(deadline).await,
                    None => std::future::pending::<()>().await,
                }
            } => {},
        }
    }
}

/// Sets the final status of a file after an upload attempt. Cleanup on drop
/// is guarded by the exact receiver-generated attempt ID, not just file ID.
struct UploadGuard {
    v2: Arc<V2State>,
    session_id: String,
    file_id: String,
    attempt_id: String,
    armed: bool,
}

impl UploadGuard {
    fn new(v2: Arc<V2State>, session_id: String, file_id: String, attempt_id: String) -> Self {
        Self {
            v2,
            session_id,
            file_id,
            attempt_id,
            armed: true,
        }
    }

    /// Serialize the irrevocable grant with cancellation in the slot lock.
    async fn grant_publication(&self) -> bool {
        let mut slot = self.v2.session.lock().await;
        let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
            return false;
        };
        if session.session_id != self.session_id || session.cancel.is_cancelled() {
            return false;
        }
        let Some(file) = session.files.get_mut(&self.file_id) else {
            return false;
        };
        if file.status != FileStatusV2::InProgress
            || file.attempt_id.as_ref() != Some(&self.attempt_id)
        {
            return false;
        }
        file.status = FileStatusV2::Publishing;
        true
    }

    async fn finish(&mut self, result: SaveResult) {
        finalize_file(
            &self.v2,
            &self.session_id,
            &self.file_id,
            &self.attempt_id,
            result,
        )
        .await;
        self.armed = false;
    }
}

impl Drop for UploadGuard {
    fn drop(&mut self) {
        if !self.armed {
            return;
        }
        let v2 = self.v2.clone();
        let session_id = std::mem::take(&mut self.session_id);
        let file_id = std::mem::take(&mut self.file_id);
        let attempt_id = std::mem::take(&mut self.attempt_id);
        tokio::spawn(async move {
            finalize_file(&v2, &session_id, &file_id, &attempt_id, SaveResult::Failed).await;
        });
    }
}

async fn publish_and_finalize(
    mut guard: UploadGuard,
    validated: ValidatedSave,
    timeout: Duration,
) -> Result<SaveResult, AppError> {
    if !guard.grant_publication().await {
        validated.abort("Upload cancelled by receiver");
        guard.finish(SaveResult::Failed).await;
        return Err(cancelled_upload_error());
    }
    // This success notification is a publication permit, not an HTTP outcome.
    let publication_rx = validated.report().expect("publication ack channel");
    let result = match tokio::time::timeout(timeout, publication_rx).await {
        Ok(Ok(Ok(()))) => SaveResult::Success,
        Ok(Ok(Err(error))) => {
            tracing::warn!("Publication failed: {error}");
            SaveResult::Failed
        }
        Ok(Err(_)) => {
            tracing::warn!("Publication acknowledgement abandoned");
            SaveResult::Failed
        }
        Err(_) => {
            tracing::warn!("Publication acknowledgement timed out; retain the verified target");
            SaveResult::Failed
        }
    };
    guard.finish(result).await;
    // A cancellation after grant affects remaining files, not this file's
    // actual publication result. In particular, a committed file is success.
    Ok(result)
}

/// Maximum number of checksum mismatch attempts on one file/token.
const MAX_UPLOAD_ATTEMPTS: u8 = 3;

/// Mark only this attempt and release the slot once no accepted file remains.
/// An idle deadline starts only when the last active attempt ends.
async fn finalize_file(
    v2: &V2State,
    session_id: &str,
    file_id: &str,
    attempt_id: &str,
    result: SaveResult,
) {
    let end_reason = {
        let mut slot = v2.session.lock().await;
        let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
            return;
        };
        if session.session_id != session_id {
            return;
        }
        let Some(file) = session.files.get_mut(file_id) else {
            return;
        };
        if !matches!(
            file.status,
            FileStatusV2::InProgress | FileStatusV2::Publishing
        ) || file.attempt_id.as_deref() != Some(attempt_id)
        {
            return;
        }
        file.status = match result {
            SaveResult::Success => FileStatusV2::Finished,
            SaveResult::HashMismatch if file.attempts < MAX_UPLOAD_ATTEMPTS => {
                FileStatusV2::Pending
            }
            SaveResult::Failed | SaveResult::HashMismatch => FileStatusV2::Failed,
        };
        file.attempt_id = None;
        session.changed.notify_one();
        if session.is_complete() {
            let reason = if session.cancel.is_cancelled() {
                session
                    .notify_cancel
                    .then_some(SessionEndReasonV2::Cancelled)
            } else {
                Some(SessionEndReasonV2::Finished)
            };
            *slot = None;
            reason
        } else {
            if !session.has_active_attempt() {
                session.idle_deadline = Some(Instant::now() + SESSION_IDLE_TIMEOUT);
            }
            None
        }
    };
    if let Some(reason) = end_reason {
        tracing::info!("Upload session ended: {session_id}, {reason:?}");
        emit_session_end(v2, session_id, reason);
    }
}

#[cfg(test)]
mod prepare_identity_tests {
    use super::*;
    use lru::LruCache;
    use std::num::NonZeroUsize;
    use tokio::sync::{mpsc, Mutex};

    fn pending(id: &str) -> SessionStateV2 {
        SessionStateV2::Pending(PendingSessionV2 {
            session_id: id.to_string(),
            sender_ip: PeerIp {
                ip: "127.0.0.1".parse().unwrap(),
                scope_id: None,
            },
            cancel: CancellationToken::new(),
        })
    }

    fn state(id: &str) -> (Arc<V2State>, mpsc::Receiver<ServerEventV2>) {
        let (event_tx, event_rx) = mpsc::channel(4);
        (
            Arc::new(V2State {
                pin: None,
                verify_checksums: false,
                event_tx,
                shutdown: CancellationToken::new(),
                session: Mutex::new(Some(pending(id))),
                cancelled_sessions: Mutex::new(LruCache::new(NonZeroUsize::new(8).unwrap())),
                pin_attempts: Mutex::new(LruCache::new(NonZeroUsize::new(8).unwrap())),
            }),
            event_rx,
        )
    }

    #[tokio::test]
    async fn cancellation_winning_slot_lock_after_decision_does_not_resurrect_session() {
        let (v2, mut events) = state("a");
        let mut guard = PendingSessionGuard::new(v2.clone(), "a".into());
        let slot = v2.session.lock().await;
        // Hold the slot exactly as a session-less sender cancel does, while a
        // received acceptance is trying to commit. No timing assumption.
        let mut commit = Box::pin(guard.complete(Some(HashMap::new())));
        tokio::select! {
            biased;
            _ = &mut commit => panic!("commit did not wait for the slot"),
            _ = std::future::ready(()) => {},
        }
        let Some(SessionStateV2::Pending(pending)) = slot.as_ref() else {
            panic!()
        };
        pending.cancel.cancel();
        drop(slot);
        assert!(commit.await.is_err());
        drop(guard);
        let event = tokio::time::timeout(std::time::Duration::from_secs(1), events.recv())
            .await
            .unwrap()
            .unwrap();
        assert!(
            matches!(event, ServerEventV2::PrepareUploadAborted { session_id } if session_id == "a")
        );
        assert!(v2.session.lock().await.is_none());
    }

    #[tokio::test]
    async fn stale_prepare_commit_and_guard_cleanup_cannot_touch_replacement() {
        let (v2, mut events) = state("b");
        let mut stale = PendingSessionGuard::new(v2.clone(), "a".into());
        assert!(stale.complete(Some(HashMap::new())).await.is_err());
        assert!(stale.complete(None).await.is_err());
        drop(stale);
        let event = tokio::time::timeout(std::time::Duration::from_secs(1), events.recv())
            .await
            .unwrap()
            .unwrap();
        assert!(
            matches!(event, ServerEventV2::PrepareUploadAborted { session_id } if session_id == "a")
        );
        let mut live = PendingSessionGuard::new(v2.clone(), "b".into());
        live.complete(Some(HashMap::new())).await.unwrap();
        assert!(
            matches!(v2.session.lock().await.as_ref(), Some(SessionStateV2::Active(session)) if session.session_id == "b")
        );
    }
    fn session_file(id: &str) -> SessionFileV2 {
        SessionFileV2 {
            dto: FileDto {
                id: id.to_string(),
                file_name: format!("{id}.bin"),
                size: 1,
                file_type: "application/octet-stream".to_string(),
                sha256: None,
                preview: None,
                metadata: None,
            },
            token: format!("token-{id}"),
            status: FileStatusV2::Pending,
            attempts: 0,
            attempt_id: None,
        }
    }

    async fn accept_two() -> (Arc<V2State>, mpsc::Receiver<ServerEventV2>) {
        let (v2, events) = state("session-a");
        let mut pending = PendingSessionGuard::new(v2.clone(), "session-a".into());
        pending
            .complete(Some(HashMap::from([
                ("file-1".into(), session_file("file-1")),
                ("file-2".into(), session_file("file-2")),
            ])))
            .await
            .unwrap();
        (v2, events)
    }

    async fn start_attempt(v2: Arc<V2State>, file: &str, attempt: &str) -> UploadGuard {
        {
            let mut slot = v2.session.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
                panic!()
            };
            let value = session.files.get_mut(file).unwrap();
            value.status = FileStatusV2::InProgress;
            value.attempt_id = Some(attempt.to_string());
            value.attempts += 1;
            session.idle_deadline = None;
            session.changed.notify_one();
        }
        UploadGuard::new(v2, "session-a".into(), file.into(), attempt.into())
    }

    #[tokio::test]
    async fn expired_first_upload_releases_exact_slot_and_only_known_tokens_observe_cancel() {
        let (v2, mut events) = accept_two().await;
        {
            let mut slot = v2.session.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
                panic!()
            };
            session.idle_deadline = Some(Instant::now() - Duration::from_millis(1));
            session.changed.notify_one();
        }
        let event = tokio::time::timeout(Duration::from_secs(1), events.recv())
            .await
            .unwrap()
            .unwrap();
        assert!(
            matches!(event, ServerEventV2::SessionEnd { session_id, reason: SessionEndReasonV2::Expired } if session_id == "session-a")
        );
        assert!(v2.session.lock().await.is_none());
        let ip = PeerIp {
            ip: "127.0.0.1".parse().unwrap(),
            scope_id: None,
        };
        assert!(matches!(
            cancelled_or_invalid(&v2, "session-a", ip, "file-1", "token-file-1").await,
            AppError::Message(StatusCode::GONE, message) if message == "Upload session expired"
        ));
        assert!(matches!(
            cancelled_or_invalid(&v2, "session-a", ip, "file-1", "forged").await,
            AppError::Message(StatusCode::FORBIDDEN, _)
        ));
        assert!(events.try_recv().is_err());
    }

    #[tokio::test]
    async fn no_idle_expiry_while_uploading_or_publishing_then_new_deadline_for_retry() {
        let (v2, mut events) = accept_two().await;
        let mut guard = start_attempt(v2.clone(), "file-1", "attempt").await;
        {
            let slot = v2.session.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_ref() else {
                panic!()
            };
            assert!(session.has_active_attempt());
            assert!(session.idle_deadline.is_none());
        }
        assert!(guard.grant_publication().await);
        assert!(
            tokio::time::timeout(Duration::from_millis(20), events.recv())
                .await
                .is_err()
        );
        guard.finish(SaveResult::Success).await;
        {
            let mut slot = v2.session.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
                panic!()
            };
            assert!(!session.has_active_attempt());
            assert!(session.idle_deadline.unwrap() > Instant::now());
            session.idle_deadline = Some(Instant::now());
            session.changed.notify_one();
        }
        let event = tokio::time::timeout(Duration::from_secs(1), events.recv())
            .await
            .unwrap()
            .unwrap();
        assert!(matches!(
            event,
            ServerEventV2::SessionEnd {
                reason: SessionEndReasonV2::Expired,
                ..
            }
        ));
        assert!(v2.session.lock().await.is_none());
    }

    #[tokio::test]
    async fn cancel_before_publication_grant_rejects_it_without_resurrection() {
        let (v2, mut events) = accept_two().await;
        let guard = start_attempt(v2.clone(), "file-1", "attempt").await;
        assert!(cancel_active_session(&v2, "session-a", None, true).await);
        let (outcome_tx, outcome_rx) = oneshot::channel();
        let (_pub_tx, pub_rx) = oneshot::channel();
        let validated = common::save::test_validated_save(outcome_tx, pub_rx);
        let result = publish_and_finalize(guard, validated, Duration::from_secs(1)).await;
        assert!(matches!(
            result,
            Err(AppError::Message(StatusCode::GONE, _))
        ));
        assert_eq!(
            outcome_rx.await.unwrap(),
            Err("Upload cancelled by receiver".into())
        );
        assert!(v2.session.lock().await.is_none());
        assert!(matches!(
            events.recv().await.unwrap(),
            ServerEventV2::SessionEnd {
                reason: SessionEndReasonV2::Cancelled,
                ..
            }
        ));
        assert!(events.try_recv().is_err());
    }

    #[tokio::test]
    async fn publication_timeout_releases_slot_even_after_local_cancel_and_does_not_emit_success() {
        let (v2, mut events) = accept_two().await;
        let guard = start_attempt(v2.clone(), "file-1", "attempt").await;
        let (outcome_tx, outcome_rx) = oneshot::channel();
        let (pub_tx, pub_rx) = oneshot::channel();
        let validated = common::save::test_validated_save(outcome_tx, pub_rx);
        let coordinator = tokio::spawn(publish_and_finalize(
            guard,
            validated,
            Duration::from_millis(100),
        ));
        assert_eq!(outcome_rx.await.unwrap(), Ok(()));
        assert!(cancel_active_session(&v2, "session-a", None, false).await);
        {
            let slot = v2.session.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_ref() else {
                panic!("publication lost its slot")
            };
            assert_eq!(session.files["file-1"].status, FileStatusV2::Publishing);
            assert_eq!(session.files["file-2"].status, FileStatusV2::Failed);
        }
        assert_eq!(coordinator.await.unwrap().unwrap(), SaveResult::Failed);
        assert!(pub_tx.send(Ok(())).is_err());
        assert!(v2.session.lock().await.is_none());
        assert!(events.try_recv().is_err());
    }

    #[tokio::test]
    async fn stale_attempt_guard_and_grant_do_not_touch_checksum_retry() {
        let (v2, _events) = accept_two().await;
        let mut first = start_attempt(v2.clone(), "file-1", "first").await;
        first.finish(SaveResult::HashMismatch).await;
        let mut second = start_attempt(v2.clone(), "file-1", "second").await;
        assert!(!first.grant_publication().await);
        finalize_file(&v2, "session-a", "file-1", "first", SaveResult::Failed).await;
        assert!(second.grant_publication().await);
        second.finish(SaveResult::Success).await;
        let slot = v2.session.lock().await;
        let Some(SessionStateV2::Active(session)) = slot.as_ref() else {
            panic!()
        };
        assert_eq!(session.files["file-1"].status, FileStatusV2::Finished);
        assert_eq!(session.files["file-2"].status, FileStatusV2::Pending);
    }
}
