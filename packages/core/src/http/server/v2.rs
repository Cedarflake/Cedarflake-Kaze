mod events;
mod receive_session;

pub use events::{
    ActiveSessionLifecycle, ActiveSessionOutcome, PrepareLifecycle, PrepareOutcome,
    PrepareUploadDecisionV2, ServerEventV2, SessionEndAuthority, SessionEndReasonV2,
};
pub(crate) use receive_session::ReceiveSessionRuntime;
use receive_session::{PrepareClaim, PrepareExpiry, ReceiveSessionError, UploadClaim};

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
use crate::http::server::common::save::{FileTimestamps, FileUploadTarget, SaveResult};
use crate::http::server::{common, AppState, RequestClientInfo, V2State};
use crate::model::discovery::{PROTOCOL_VERSION_V2, ProtocolType};
use crate::model::transfer::complete_inline_message;
use crate::util::filename;
use hyper::body::Incoming;
use hyper::{Request, Response, StatusCode};
use std::sync::Arc;
use tokio::sync::oneshot;

// HTTP error mapping belongs to ingress/response handling, not the session
// state machine. Preserve the existing status and message for every outcome.
impl From<ReceiveSessionError> for AppError {
    fn from(error: ReceiveSessionError) -> Self {
        match error {
            ReceiveSessionError::Overloaded => AppError::Status(StatusCode::SERVICE_UNAVAILABLE),
            ReceiveSessionError::Conflict => AppError::Message(
                StatusCode::CONFLICT,
                "Blocked by another session".to_string(),
            ),
            ReceiveSessionError::PrepareCancelled => {
                AppError::Message(StatusCode::FORBIDDEN, "Cancelled by sender".to_string())
            }
            ReceiveSessionError::UploadCancelled => {
                AppError::Message(StatusCode::GONE, "Upload cancelled by receiver".to_string())
            }
            ReceiveSessionError::Expired => {
                AppError::Message(StatusCode::GONE, "Upload session expired".to_string())
            }
            ReceiveSessionError::InvalidToken => AppError::Message(
                StatusCode::FORBIDDEN,
                "Invalid token or IP address".to_string(),
            ),
            ReceiveSessionError::CoordinatorLost => {
                AppError::Status(StatusCode::INTERNAL_SERVER_ERROR)
            }
            ReceiveSessionError::InvalidDecision => AppError::Message(
                StatusCode::INTERNAL_SERVER_ERROR,
                "Invalid upload decision".to_string(),
            ),
        }
    }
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
    let fingerprint_valid = match client_info.verified_fingerprint() {
        Some(fingerprint) => payload.fingerprint.eq_ignore_ascii_case(&fingerprint),
        // A plaintext registration can advertise an unverified HTTP channel only.
        None => !client_info.tls && payload.protocol == ProtocolType::Http,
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

fn prepare_expiry_error(resolution: PrepareExpiry, expired: AppError) -> AppError {
    match resolution {
        PrepareExpiry::Expired => expired,
        PrepareExpiry::Cancelled => ReceiveSessionError::PrepareCancelled.into(),
        PrepareExpiry::Stale => AppError::Message(
            StatusCode::CONFLICT,
            "Prepare request no longer current".to_string(),
        ),
    }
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

    // Parsing a large batch may temporarily hold both raw and decoded JSON.
    // Limit this phase separately from the human decision and file uploads.
    static PREPARE_READS: tokio::sync::Semaphore = tokio::sync::Semaphore::const_new(4);
    let mut payload = {
        let _read = PREPARE_READS
            .try_acquire()
            .map_err(|_| AppError::Status(StatusCode::SERVICE_UNAVAILABLE))?;
        req.into_body()
            .collect_to_json::<PrepareUploadRequestDtoV2>(PREPARE_UPLOAD_BODY_LIMIT)
            .await?
    };

    if payload.files.is_empty() {
        return Err(AppError::BadRequest("No files provided".to_string()));
    }
    // The offered map key, DTO id, accepted subset and upload token must
    // denote the same file. Validate before claiming a slot or emitting UI
    // events. Distinct map keys cannot smuggle duplicate logical IDs.
    if payload
        .files
        .iter()
        .any(|(key, file)| key.trim().is_empty() || key != &file.id)
    {
        return Err(AppError::BadRequest(
            "Inconsistent prepare file identity".to_string(),
        ));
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
    let sender_fingerprint = client_info.verified_fingerprint();
    if sender_fingerprint
        .as_deref()
        .is_some_and(|fingerprint| !payload.info.fingerprint.eq_ignore_ascii_case(fingerprint))
    {
        return Err(AppError::Message(
            StatusCode::FORBIDDEN,
            "Fingerprint does not match the client certificate".to_string(),
        ));
    }

    // A complete inline message carries all of its UTF-8 bytes here, not
    // in a later upload body. Verify any declared checksum before claiming
    // a slot or emitting a preview the application can display or persist.
    // A missing checksum remains compatible; ordinary files still verify
    // actual uploaded bytes in the upload handler.
    if v2.verify_checksums {
        let inline_with_checksum = complete_inline_message(&payload.files).zip(
            payload
                .files
                .values()
                .next()
                .and_then(|file| file.sha256.as_deref()),
        );
        if inline_with_checksum.is_some_and(|(preview, expected)| {
            !crate::crypto::hash::sha256_hex(preview.as_bytes()).eq_ignore_ascii_case(expected)
        }) {
            return Err(AppError::Message(
                StatusCode::UNPROCESSABLE_ENTITY,
                "Inline message checksum mismatch".to_string(),
            ));
        }
    }

    let PrepareClaim {
        session_id,
        cancel: cancelled,
        lifecycle,
        guard: mut pending_guard,
    } = v2.receive.claim_prepare(client_info.ip).await?;

    let (decision_tx, decision_rx) = oneshot::channel();
    let event = ServerEventV2::PrepareUpload {
        session_id: session_id.clone(),
        ip: client_info.ip,
        info: payload.info,
        sender_fingerprint,
        files: payload.files.clone(),
        decision_tx,
        lifecycle,
    };
    let sent = tokio::select! {
        biased;
        _ = cancelled.cancelled() => return Err(ReceiveSessionError::PrepareCancelled.into()),
        sent = tokio::time::timeout(v2.receive_timeouts.event_delivery, v2.event_tx.send(event)) => sent,
    };
    match sent {
        Ok(Ok(())) => {}
        Ok(Err(_)) => {
            let resolution = pending_guard.expire(false).await;
            return Err(prepare_expiry_error(
                resolution,
                AppError::Status(StatusCode::INTERNAL_SERVER_ERROR),
            ));
        }
        Err(_) => {
            let resolution = pending_guard.expire(false).await;
            return Err(prepare_expiry_error(
                resolution,
                AppError::Message(
                    StatusCode::SERVICE_UNAVAILABLE,
                    "Receive event delivery timed out".to_string(),
                ),
            ));
        }
    }

    // The sender may cancel the request while the application is deciding.
    // Returning with the guard still armed frees the slot and emits
    // [ServerEventV2::PrepareUploadAborted], like a dropped connection.
    let decision = tokio::select! {
        biased;
        _ = cancelled.cancelled() => return Err(ReceiveSessionError::PrepareCancelled.into()),
        decision = tokio::time::timeout(v2.receive_timeouts.prepare_decision, decision_rx) => match decision {
            Ok(Ok(decision)) => decision,
            Ok(Err(_)) => return Err(AppError::Status(StatusCode::INTERNAL_SERVER_ERROR)),
            Err(_) => {
                let resolution = pending_guard.expire(true).await;
                return Err(prepare_expiry_error(resolution, AppError::Message(StatusCode::REQUEST_TIMEOUT, "Receive request expired while waiting for a decision".to_string())));
            }
        }
    };

    let accepted_ids = match decision {
        PrepareUploadDecisionV2::Decline => {
            pending_guard.decline().await?;
            return Err(AppError::Message(
                StatusCode::FORBIDDEN,
                "Rejected".to_string(),
            ));
        }
        PrepareUploadDecisionV2::Accept(ids) => ids,
    };

    let Some(tokens) = pending_guard.accept(payload.files, accepted_ids).await? else {
        let mut res = Response::new(empty_body());
        *res.status_mut() = StatusCode::NO_CONTENT;
        return Ok(res);
    };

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

type TargetClaimResponse =
    Result<Result<FileUploadTarget, oneshot::error::RecvError>, tokio::time::error::Elapsed>;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum TargetClaimFailure {
    Cancelled,
    Unavailable,
    TimedOut,
}

impl TargetClaimFailure {
    fn into_app_error(self, cancel: &tokio_util::sync::CancellationToken) -> AppError {
        match self {
            Self::Cancelled => ReceiveSessionError::UploadCancelled.into(),
            Self::Unavailable if cancel.is_cancelled() => {
                ReceiveSessionError::UploadCancelled.into()
            }
            Self::Unavailable => AppError::Status(StatusCode::INTERNAL_SERVER_ERROR),
            Self::TimedOut if cancel.is_cancelled() => ReceiveSessionError::UploadCancelled.into(),
            Self::TimedOut => AppError::Message(
                StatusCode::REQUEST_TIMEOUT,
                "Receive target claim expired".to_string(),
            ),
        }
    }
}

/// Preserve target priority: once a target is handed over, the actual writer
/// owns its release even when cancellation is simultaneously ready.
async fn wait_upload_target(
    response: impl std::future::Future<Output = TargetClaimResponse>,
    cancel: &tokio_util::sync::CancellationToken,
) -> Result<FileUploadTarget, TargetClaimFailure> {
    tokio::select! {
        biased;
        target = response => match target {
            Ok(Ok(target)) => Ok(target),
            Ok(Err(_)) => Err(TargetClaimFailure::Unavailable),
            Err(_) => Err(TargetClaimFailure::TimedOut),
        },
        _ = cancel.cancelled() => Err(TargetClaimFailure::Cancelled),
    }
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

    let UploadClaim {
        file: file_dto,
        attempt_id,
        cancel,
        guard: mut upload_guard,
    } = v2
        .receive
        .claim_upload(session_id, file_id, token, client_info.ip)
        .await?;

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
        _ = cancel.cancelled() => return Err(ReceiveSessionError::UploadCancelled.into()),
        sent = tokio::time::timeout(v2.receive_timeouts.event_delivery, v2.event_tx.send(event)) => sent,
    };
    match sent {
        Ok(Ok(())) => {}
        Ok(Err(_)) => {
            upload_guard.finish(SaveResult::Failed).await;
            return Err(AppError::Status(StatusCode::INTERNAL_SERVER_ERROR));
        }
        Err(_) => {
            upload_guard.finish(SaveResult::Failed).await;
            return Err(AppError::Message(
                StatusCode::SERVICE_UNAVAILABLE,
                "Upload target event delivery timed out".to_string(),
            ));
        }
    }

    let target = match wait_upload_target(
        tokio::time::timeout(v2.receive_timeouts.upload_target, target_rx),
        &cancel,
    )
    .await
    {
        Ok(target) => target,
        Err(failure) => {
            if failure != TargetClaimFailure::Cancelled {
                upload_guard.finish(SaveResult::Failed).await;
            }
            return Err(failure.into_app_error(&cancel));
        }
    };
    let validated = common::save::save_req_to_target(
        req,
        target,
        common::save::SaveOptions {
            file_size,
            expected_sha256: expected_sha256.as_deref(),
            timestamps,
            idle: v2.receive_timeouts.upload_idle,
            work: upload_guard.work.clone(),
        },
        &cancel,
    )
    .await;

    let result = upload_guard.complete_validated(validated, &cancel).await?;

    match result {
        SaveResult::Success => Ok(Response::new(empty_body())),
        SaveResult::Failed => Err(AppError::Status(StatusCode::INTERNAL_SERVER_ERROR)),
        SaveResult::IdleTimeout => Err(AppError::Message(
            StatusCode::REQUEST_TIMEOUT,
            "Upload stalled".to_string(),
        )),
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

    if !v2
        .receive
        .cancel_from_sender(client_info.ip, session_id.map(String::as_str))
        .await
    {
        if let Some(session_id) = session_id {
            // Not one of our upload sessions: the remote device may be
            // cancelling a transfer this application is sending to it.
            // A successful response cannot claim an event was handed to
            // the observer when its queue rejected or timed out the send.
            if !matches!(
                tokio::time::timeout(
                    v2.receive_timeouts.event_delivery,
                    v2.event_tx.send(ServerEventV2::CancelReceived {
                        ip: client_info.ip,
                        session_id: session_id.clone(),
                    }),
                )
                .await,
                Ok(Ok(()))
            ) {
                return Err(AppError::Message(
                    StatusCode::SERVICE_UNAVAILABLE,
                    "Cancel event delivery unavailable".to_string(),
                ));
            }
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

#[cfg(test)]
mod target_claim_tests {
    use super::*;
    use crate::http::dto::ErrorResponse;
    use crate::http::{StatusCodeError, UploadRejection};
    use http_body_util::BodyExt;

    #[tokio::test]
    async fn upload_rejections_preserve_the_v2_wire_distinctions() {
        for (failure, expected) in [
            (
                ReceiveSessionError::Overloaded,
                Some(UploadRejection::Capacity),
            ),
            (
                ReceiveSessionError::UploadCancelled,
                Some(UploadRejection::CancelledByReceiver),
            ),
            (ReceiveSessionError::Expired, None),
        ] {
            let response = AppError::from(failure).to_response();
            let status = response.status().as_u16();
            let bytes = response.into_body().collect().await.unwrap().to_bytes();
            let message = serde_json::from_slice::<ErrorResponse>(&bytes)
                .unwrap()
                .message;
            let error = StatusCodeError {
                status,
                message: Some(message),
            };
            assert_eq!(error.upload_rejection(), expected);
        }
    }

    #[tokio::test]
    async fn simultaneous_ready_target_timeout_and_exact_cancellation_report_cancel() {
        let elapsed: TargetClaimResponse = tokio::time::timeout(
            std::time::Duration::ZERO,
            std::future::pending::<Result<FileUploadTarget, oneshot::error::RecvError>>(),
        )
        .await;
        assert!(elapsed.is_err());
        let cancel = tokio_util::sync::CancellationToken::new();
        cancel.cancel();
        let failure = wait_upload_target(std::future::ready(elapsed), &cancel)
            .await
            .unwrap_err();
        assert_eq!(failure, TargetClaimFailure::TimedOut);
        assert!(matches!(
            failure.into_app_error(&cancel),
            AppError::Message(StatusCode::GONE, _)
        ));
    }

    #[tokio::test]
    async fn already_acquired_target_remains_owned_when_cancel_is_ready() {
        let (binary_tx, mut binary_rx) = tokio::sync::mpsc::channel(1);
        let (_result_tx, result_rx) = oneshot::channel();
        let cancel = tokio_util::sync::CancellationToken::new();
        cancel.cancel();
        let target = wait_upload_target(
            std::future::ready(Ok(Ok(FileUploadTarget::Stream {
                binary_tx,
                result_rx,
            }))),
            &cancel,
        )
        .await
        .unwrap();
        assert!(matches!(
            binary_rx.try_recv(),
            Err(tokio::sync::mpsc::error::TryRecvError::Empty)
        ));
        drop(target);
        assert!(matches!(
            binary_rx.try_recv(),
            Err(tokio::sync::mpsc::error::TryRecvError::Disconnected)
        ));
    }
}
