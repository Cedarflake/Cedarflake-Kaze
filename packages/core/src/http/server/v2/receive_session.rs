use super::{
    ActiveSessionLifecycle, ActiveSessionOutcome, PrepareLifecycle, PrepareOutcome, ServerEventV2,
    SessionEndAuthority, SessionEndReasonV2,
};
use crate::http::server::common::save::{ReceiveError, SaveResult, ValidatedSave};
use crate::http::server::common::session::{
    CancelledUploadSession, FileStatusV2, PendingSessionV2, SessionFileV2, SessionStateV2,
    UploadSessionV2,
};
use crate::http::server::PeerIp;
use crate::model::transfer::{complete_inline_message, FileDto};
use lru::LruCache;
use std::collections::{HashMap, HashSet};
use std::num::NonZeroUsize;
use std::sync::Arc;
use std::time::Duration;
use tokio::sync::{mpsc, Mutex, Notify, Semaphore};
use tokio::time::Instant;
use tokio_util::sync::CancellationToken;
use uuid::Uuid;

// A dropped HTTP request can leave a writer or a granted publication alive.
// Share the same permit until both the exact attempt and its writer finish.
static RECEIVE_WORK: Semaphore = Semaphore::const_new(16);

/// Owns the single receive slot and bounded cancelled-session proof cache.
/// The HTTP ingress and application handle invoke transitions; neither
/// holds a lock or changes a file's status directly.
pub(crate) struct ReceiveSessionRuntime {
    slot: Mutex<Option<SessionStateV2>>,
    cancelled_sessions: Mutex<LruCache<String, CancelledUploadSession>>,
    event_tx: mpsc::Sender<ServerEventV2>,
    // A single bounded compatibility copy retry for raw queue consumers.
    terminal_copy_retry: Arc<Semaphore>,
    terminal_copy_timeout: Duration,
    shutdown: CancellationToken,
}

#[derive(Debug)]
pub(super) enum ReceiveSessionError {
    Conflict,
    Overloaded,
    PrepareCancelled,
    UploadCancelled,
    Expired,
    InvalidToken,
    CoordinatorLost,
    InvalidDecision,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(super) enum PrepareExpiry {
    Expired,
    Cancelled,
    Stale,
}

pub(super) struct PrepareClaim {
    pub(super) session_id: String,
    pub(super) cancel: CancellationToken,
    pub(super) lifecycle: Arc<PrepareLifecycle>,
    pub(super) guard: PendingSessionGuard,
}

pub(super) struct UploadClaim {
    pub(super) file: FileDto,
    pub(super) attempt_id: String,
    pub(super) cancel: CancellationToken,
    pub(super) guard: UploadGuard,
}

impl ReceiveSessionRuntime {
    pub(crate) fn new(
        event_tx: mpsc::Sender<ServerEventV2>,
        shutdown: CancellationToken,
        terminal_copy_timeout: Duration,
    ) -> Arc<Self> {
        Arc::new(Self {
            slot: Mutex::new(None),
            cancelled_sessions: Mutex::new(LruCache::new(NonZeroUsize::new(8).unwrap())),
            event_tx,
            terminal_copy_retry: Arc::new(Semaphore::new(1)),
            terminal_copy_timeout,
            shutdown,
        })
    }

    /// Atomically claim the one pending request slot before sending its
    /// decision event. The guard releases it if the request is abandoned.
    pub(super) async fn claim_prepare(
        self: &Arc<Self>,
        sender_ip: PeerIp,
    ) -> Result<PrepareClaim, ReceiveSessionError> {
        let session_id = Uuid::new_v4().to_string();
        let cancel = CancellationToken::new();
        {
            let mut slot = self.slot.lock().await;
            if slot.is_some() {
                return Err(ReceiveSessionError::Conflict);
            }
            *slot = Some(SessionStateV2::Pending(PendingSessionV2 {
                session_id: session_id.clone(),
                sender_ip,
                cancel: cancel.clone(),
            }));
        }
        let guard = PendingSessionGuard::new(self.clone(), session_id.clone());
        Ok(PrepareClaim {
            session_id,
            cancel,
            lifecycle: guard.lifecycle.clone(),
            guard,
        })
    }

    /// Authenticate the exact accepted file and reserve a unique attempt.
    /// Lock order is the receive slot, then the cancelled-session cache.
    pub(super) async fn claim_upload(
        self: &Arc<Self>,
        session_id: &str,
        file_id: &str,
        token: &str,
        sender_ip: PeerIp,
    ) -> Result<UploadClaim, ReceiveSessionError> {
        let attempt_id = Uuid::new_v4().to_string();
        let (file, cancel, work, attempt) = {
            let mut slot = self.slot.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
                return Err(
                    cancelled_or_invalid(self, session_id, sender_ip, file_id, token).await,
                );
            };
            if session.session_id != session_id || session.sender_ip != sender_ip {
                return Err(
                    cancelled_or_invalid(self, session_id, sender_ip, file_id, token).await,
                );
            }
            let Some(file) = session.files.get_mut(file_id) else {
                return Err(ReceiveSessionError::InvalidToken);
            };
            if file.token != token {
                return Err(ReceiveSessionError::InvalidToken);
            }
            if session.cancel.is_cancelled() {
                // The matching active slot may outlive a bounded cancellation
                // proof while a granted publication finishes.
                return Err(ReceiveSessionError::UploadCancelled);
            }
            if file.status != FileStatusV2::Pending {
                return Err(ReceiveSessionError::InvalidToken);
            }
            let work = RECEIVE_WORK
                .try_acquire()
                .map_err(|_| ReceiveSessionError::Overloaded)?;
            file.status = FileStatusV2::InProgress;
            file.attempts = file.attempts.saturating_add(1);
            file.attempt_id = Some(attempt_id.clone());
            let dto = file.dto.clone();
            session.idle_deadline = None;
            session.changed.notify_one();
            (dto, session.cancel.clone(), work, file.attempts)
        };
        let guard = UploadGuard::new(
            self.clone(),
            session_id.to_string(),
            file_id.to_string(),
            attempt_id.clone(),
            attempt,
            work,
        );
        Ok(UploadClaim {
            file,
            attempt_id,
            cancel,
            guard,
        })
    }

    /// Accept a session-less cancel only from the matching pending sender.
    /// An active cancellation always requires the exact session and peer.
    pub(super) async fn cancel_from_sender(
        &self,
        sender_ip: PeerIp,
        session_id: Option<&str>,
    ) -> bool {
        {
            let slot = self.slot.lock().await;
            if let Some(SessionStateV2::Pending(pending)) = slot.as_ref() {
                if pending.sender_ip == sender_ip
                    && session_id.is_none_or(|id| id == pending.session_id)
                {
                    tracing::info!(
                        "Pending upload session cancelled by sender: {}",
                        pending.session_id
                    );
                    pending.cancel.cancel();
                    return true;
                }
            }
        }
        if let Some(session_id) = session_id {
            if cancel_active_session(self, session_id, Some(sender_ip), true).await {
                tracing::info!("Upload session cancelled by sender: {session_id}");
                return true;
            }
        }
        false
    }

    /// Local cancellation has already been shown by the application, so no
    /// terminal cancellation event is emitted back to its UI.
    pub(crate) async fn cancel_from_application(&self, session_id: &str) -> bool {
        {
            let slot = self.slot.lock().await;
            if let Some(SessionStateV2::Pending(pending)) = slot.as_ref() {
                if pending.session_id == session_id {
                    pending.cancel.cancel();
                    return true;
                }
            }
        }
        cancel_active_session(self, session_id, None, false).await
    }
}

/// Only matching, bounded token proof may distinguish cancellation / expiry
/// from an invalid token. Call while holding the slot lock when applicable.
async fn cancelled_or_invalid(
    runtime: &ReceiveSessionRuntime,
    session_id: &str,
    ip: PeerIp,
    file_id: &str,
    token: &str,
) -> ReceiveSessionError {
    let sessions = runtime.cancelled_sessions.lock().await;
    match sessions
        .peek(session_id)
        .filter(|session| session.matches(ip, file_id, token))
    {
        Some(session) if session.expired => ReceiveSessionError::Expired,
        Some(_) => ReceiveSessionError::UploadCancelled,
        None => ReceiveSessionError::InvalidToken,
    }
}

/// Frees a claimed `Pending` session slot unless a session was created.
///
/// The cleanup also runs on drop so the slot is not leaked
/// when the request future is cancelled (e.g. the sender disconnected
/// while the application was still deciding).
pub(super) struct PendingSessionGuard {
    v2: Arc<ReceiveSessionRuntime>,
    session_id: String,
    lifecycle: Arc<PrepareLifecycle>,
    armed: bool,
}

impl PendingSessionGuard {
    fn new(v2: Arc<ReceiveSessionRuntime>, session_id: String) -> Self {
        Self {
            v2,
            session_id,
            lifecycle: PrepareLifecycle::new(),
            armed: true,
        }
    }

    /// Release the exact expired pending claim before answering the peer.
    /// A prepare event that never reached the app needs no visible expiry.
    pub(super) async fn expire(&mut self, was_presented: bool) -> PrepareExpiry {
        if !self.armed {
            return PrepareExpiry::Stale;
        }
        let mut slot = self.v2.slot.lock().await;
        let resolution = match slot.as_ref() {
            Some(SessionStateV2::Pending(pending)) if pending.session_id == self.session_id => {
                if pending.cancel.is_cancelled() {
                    PrepareExpiry::Cancelled
                } else {
                    PrepareExpiry::Expired
                }
            }
            _ => PrepareExpiry::Stale,
        };
        // Commit the actual exact-guard outcome while the slot is still
        // owned. B cannot claim it while A's authority still says awaiting.
        // The lifecycle itself never overwrites a legitimate prior settle.
        self.lifecycle
            .settle(if resolution == PrepareExpiry::Expired {
                PrepareOutcome::Expired
            } else {
                PrepareOutcome::Aborted
            });
        if resolution != PrepareExpiry::Stale {
            *slot = None;
        }
        self.armed = false;
        drop(slot);
        if was_presented {
            emit_pending_terminal(&self.v2, &self.session_id, self.lifecycle.clone());
        }
        resolution
    }

    pub(super) async fn decline(&mut self) -> Result<(), ReceiveSessionError> {
        self.complete(None).await
    }

    /// Convert the accepted subset to receiver-owned file tokens and commit
    /// only the exact still-live pending slot. Only complete inline text permits 204.
    pub(super) async fn accept(
        &mut self,
        offered: HashMap<String, FileDto>,
        accepted: HashSet<String>,
    ) -> Result<Option<HashMap<String, String>>, ReceiveSessionError> {
        // Accept only an exact subset. Empty acceptance acknowledges text
        // already received in full, not an ordinary file or an incomplete preview.
        if accepted.iter().any(|id| !offered.contains_key(id))
            || (accepted.is_empty() && complete_inline_message(&offered).is_none())
        {
            self.complete_with_outcome(None, PrepareOutcome::Aborted)
                .await?;
            emit_pending_terminal(&self.v2, &self.session_id, self.lifecycle.clone());
            return Err(ReceiveSessionError::InvalidDecision);
        }

        let files: HashMap<String, SessionFileV2> = offered
            .into_iter()
            .filter(|(id, _)| accepted.contains(id))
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
            self.complete_with_outcome(None, PrepareOutcome::Accepted)
                .await?;
            return Ok(None);
        }
        let tokens = files
            .iter()
            .map(|(id, file)| (id.clone(), file.token.clone()))
            .collect();
        self.complete(Some(files)).await?;
        Ok(Some(tokens))
    }

    /// Commits a decision only while the matching pending session is still
    /// alive. Cancellation and this transition are serialized by the slot lock.
    async fn complete(
        &mut self,
        files: Option<HashMap<String, SessionFileV2>>,
    ) -> Result<(), ReceiveSessionError> {
        let outcome = if files.is_some() {
            PrepareOutcome::Accepted
        } else {
            PrepareOutcome::Declined
        };
        self.complete_with_outcome(files, outcome).await
    }

    async fn complete_with_outcome(
        &mut self,
        files: Option<HashMap<String, SessionFileV2>>,
        outcome: PrepareOutcome,
    ) -> Result<(), ReceiveSessionError> {
        let mut slot = self.v2.slot.lock().await;
        let Some(SessionStateV2::Pending(pending)) = slot.as_ref() else {
            return Err(ReceiveSessionError::PrepareCancelled);
        };
        if pending.session_id != self.session_id || pending.cancel.is_cancelled() {
            return Err(ReceiveSessionError::PrepareCancelled);
        }
        let changed = Arc::new(Notify::new());
        let accepted = files.is_some();
        *slot = files.map(|files| {
            SessionStateV2::Active(UploadSessionV2 {
                session_id: pending.session_id.clone(),
                lifecycle: self.lifecycle.begin_active_session(),
                sender_ip: pending.sender_ip,
                files,
                cancel: pending.cancel.clone(),
                idle_deadline: Some(Instant::now() + SESSION_IDLE_TIMEOUT),
                changed: changed.clone(),
                notify_cancel: false,
            })
        });
        self.armed = false;
        self.lifecycle.settle(outcome);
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
        let lifecycle = self.lifecycle.clone();
        // The request cannot be accepted after its owning future disappears.
        // Publish this before asynchronous slot release so a closed responder
        // never depends on a full queue to report its exact abort.
        lifecycle.settle(PrepareOutcome::Aborted);
        tokio::spawn(async move {
            clear_pending_session(&v2, &session_id).await;
            emit_pending_terminal(&v2, &session_id, lifecycle);
        });
    }
}

/// Preserve the old exact notification when there is room. The request's
/// own watch is the authority; a full queue never creates a detached waiting
/// send or retains a global backlog of pending terminal events.
fn emit_pending_terminal(
    v2: &ReceiveSessionRuntime,
    session_id: &str,
    lifecycle: Arc<PrepareLifecycle>,
) {
    let event = match lifecycle.outcome() {
        PrepareOutcome::Expired => ServerEventV2::SessionEnd {
            session_id: session_id.to_string(),
            reason: SessionEndReasonV2::Expired,
            authority: SessionEndAuthority::Pending(lifecycle),
        },
        PrepareOutcome::Aborted => ServerEventV2::PrepareUploadAborted {
            session_id: session_id.to_string(),
            lifecycle,
        },
        _ => return,
    };
    if v2.event_tx.try_send(event).is_err() {
        tracing::debug!("Pending terminal queue unavailable; exact lifecycle retains outcome");
    }
}
async fn clear_pending_session(v2: &ReceiveSessionRuntime, session_id: &str) -> bool {
    let mut slot = v2.slot.lock().await;
    if matches!(slot.as_ref(), Some(SessionStateV2::Pending(pending)) if pending.session_id == session_id)
    {
        *slot = None;
        true
    } else {
        false
    }
}

/// Maximum time awaiting an actual publication result, never applied to a
/// body being received. Gallery publication can involve copying large files.
const PUBLICATION_TIMEOUT: Duration = Duration::from_secs(10 * 60);

/// Time available for the first upload or the next idle/retry upload.
/// An active body or a granted publication is not subject to this deadline.
const SESSION_IDLE_TIMEOUT: Duration = Duration::from_secs(120);

/// The accepted session's own authority survives even a completely full
/// queue. A queue copy has at most one bounded compatibility retry per generation.
fn emit_active_terminal(
    v2: &ReceiveSessionRuntime,
    session_id: &str,
    lifecycle: Arc<ActiveSessionLifecycle>,
) {
    if let ActiveSessionOutcome::Ended(reason) = lifecycle.outcome() {
        let event = ServerEventV2::SessionEnd {
            session_id: session_id.to_string(),
            reason,
            authority: SessionEndAuthority::Active(lifecycle),
        };
        if let Err(mpsc::error::TrySendError::Full(event)) = v2.event_tx.try_send(event) {
            let Ok(permit) = v2.terminal_copy_retry.clone().try_acquire_owned() else {
                return;
            };
            let tx = v2.event_tx.clone();
            let shutdown = v2.shutdown.clone();
            let timeout = v2.terminal_copy_timeout;
            tokio::spawn(async move {
                let _permit = permit;
                tokio::select! {
                    biased;
                    _ = shutdown.cancelled() => {},
                    _ = tokio::time::timeout(timeout, tx.send(event)) => {},
                }
            });
        }
    }
}

/// Cancel atomically with granting publication. Pending or ungranted attempts
/// cannot publish; their writer owns cleanup until it has closed its target.
/// Granted attempts keep the session slot until their ack or timeout.
async fn cancel_active_session(
    v2: &ReceiveSessionRuntime,
    session_id: &str,
    sender: Option<PeerIp>,
    notify_app: bool,
) -> bool {
    let retired = {
        let mut slot = v2.slot.lock().await;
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
            None
        } else {
            let lifecycle = session.lifecycle.clone();
            // The exact cancellation wins before B may acquire this slot.
            lifecycle.settle(notify_app.then_some(SessionEndReasonV2::Cancelled));
            *slot = None;
            Some(lifecycle)
        }
    };
    if let Some(lifecycle) = retired {
        emit_active_terminal(v2, session_id, lifecycle);
    }
    true
}

/// Watches only the exact accepted session. A notification (including one
/// sent before we await it) rechecks the deadline and active states.
async fn watch_idle_session(
    v2: Arc<ReceiveSessionRuntime>,
    session_id: String,
    changed: Arc<Notify>,
) {
    loop {
        let deadline = {
            let mut slot = v2.slot.lock().await;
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
                    let lifecycle = session.lifecycle.clone();
                    lifecycle.settle(Some(SessionEndReasonV2::Expired));
                    *slot = None;
                    drop(slot);
                    tracing::info!("Upload session expired while idle: {session_id}");
                    emit_active_terminal(&v2, &session_id, lifecycle);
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
pub(super) struct UploadGuard {
    pub(super) work: Arc<tokio::sync::SemaphorePermit<'static>>,
    v2: Arc<ReceiveSessionRuntime>,
    session_id: String,
    file_id: String,
    attempt_id: String,
    attempt: u8,
    armed: bool,
}

impl UploadGuard {
    fn new(
        v2: Arc<ReceiveSessionRuntime>,
        session_id: String,
        file_id: String,
        attempt_id: String,
        attempt: u8,
        work: tokio::sync::SemaphorePermit<'static>,
    ) -> Self {
        Self {
            work: Arc::new(work),
            v2,
            session_id,
            file_id,
            attempt_id,
            attempt,
            armed: true,
        }
    }

    /// Retains the exact attempt until publication has returned or its
    /// coordinator expires. Dropping a request cannot drop a granted writer.
    pub(super) async fn complete_validated(
        mut self,
        validated: ValidatedSave,
        cancel: &CancellationToken,
    ) -> Result<SaveResult, ReceiveSessionError> {
        if validated.result == SaveResult::Success && validated.publication_rx.is_some() {
            tokio::spawn(publish_and_finalize(self, validated, PUBLICATION_TIMEOUT))
                .await
                .map_err(|_| ReceiveSessionError::CoordinatorLost)?
        } else {
            let result = validated.result;
            // Keep the HTTP 422 response stable, but tell the local writer
            // when it can retire the retry target before the batch ends.
            if result == SaveResult::HashMismatch && self.attempt >= MAX_UPLOAD_ATTEMPTS {
                validated.abort(ReceiveError::ChecksumRetriesExhausted);
            } else {
                drop(validated.report());
            }
            self.finish(result).await;
            if cancel.is_cancelled() {
                return Err(ReceiveSessionError::UploadCancelled);
            }
            Ok(result)
        }
    }

    /// Serialize the irrevocable grant with cancellation in the slot lock.
    async fn grant_publication(&self) -> bool {
        let mut slot = self.v2.slot.lock().await;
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

    pub(super) async fn finish(&mut self, result: SaveResult) {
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
) -> Result<SaveResult, ReceiveSessionError> {
    if !guard.grant_publication().await {
        validated.abort(ReceiveError::CancelledByReceiver);
        guard.finish(SaveResult::Failed).await;
        return Err(ReceiveSessionError::UploadCancelled);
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
    v2: &ReceiveSessionRuntime,
    session_id: &str,
    file_id: &str,
    attempt_id: &str,
    result: SaveResult,
) {
    let retired = {
        let mut slot = v2.slot.lock().await;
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
            SaveResult::Failed | SaveResult::IdleTimeout | SaveResult::HashMismatch => {
                FileStatusV2::Failed
            }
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
            let lifecycle = session.lifecycle.clone();
            // Only the exact completed file attempt can settle its session.
            // A grant remains authoritative until its actual result.
            lifecycle.settle(reason);
            *slot = None;
            Some(lifecycle)
        } else {
            if !session.has_active_attempt() {
                session.idle_deadline = Some(Instant::now() + SESSION_IDLE_TIMEOUT);
            }
            None
        }
    };
    if let Some(lifecycle) = retired {
        tracing::info!(
            "Upload session ended: {session_id}, {:?}",
            lifecycle.outcome()
        );
        emit_active_terminal(v2, session_id, lifecycle);
    }
}

#[cfg(test)]
mod prepare_identity_tests {
    use super::*;
    use crate::http::server::common;
    use tokio::sync::oneshot;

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

    fn state(id: &str) -> (Arc<ReceiveSessionRuntime>, mpsc::Receiver<ServerEventV2>) {
        let (event_tx, event_rx) = mpsc::channel(4);
        (
            Arc::new(ReceiveSessionRuntime {
                event_tx,
                terminal_copy_retry: Arc::new(Semaphore::new(1)),
                terminal_copy_timeout: Duration::from_secs(10),
                shutdown: CancellationToken::new(),
                slot: Mutex::new(Some(pending(id))),
                cancelled_sessions: Mutex::new(LruCache::new(NonZeroUsize::new(8).unwrap())),
            }),
            event_rx,
        )
    }

    #[tokio::test]
    async fn cancellation_winning_slot_lock_after_decision_does_not_resurrect_session() {
        let (v2, mut events) = state("a");
        let mut guard = PendingSessionGuard::new(v2.clone(), "a".into());
        let slot = v2.slot.lock().await;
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
            matches!(event, ServerEventV2::PrepareUploadAborted { session_id, .. } if session_id == "a")
        );
        assert!(v2.slot.lock().await.is_none());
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
            matches!(event, ServerEventV2::PrepareUploadAborted { session_id, .. } if session_id == "a")
        );
        let mut live = PendingSessionGuard::new(v2.clone(), "b".into());
        live.complete(Some(HashMap::new())).await.unwrap();
        assert!(
            matches!(v2.slot.lock().await.as_ref(), Some(SessionStateV2::Active(session)) if session.session_id == "b")
        );
    }
    #[tokio::test(flavor = "multi_thread", worker_threads = 2)]
    async fn pending_expiry_cannot_release_slot_before_its_authority_is_published() {
        let (runtime, _) = state("a");
        let mut guard = PendingSessionGuard::new(runtime.clone(), "a".into());
        let lifecycle = guard.lifecycle.clone();
        let observed = lifecycle.subscribe();
        // Deliberately block the watch writer at its publication operation.
        // This exposes the old gap deterministically without depending on
        // how two ordinary tasks happen to be scheduled.
        let publication_gate = observed.borrow();
        assert_eq!(*publication_gate, PrepareOutcome::AwaitingDecision);
        let expiry = tokio::spawn(async move {
            guard.expire(true).await;
        });
        let ip = PeerIp {
            ip: "127.0.0.1".parse().unwrap(),
            scope_id: None,
        };
        let premature = tokio::time::timeout(Duration::from_millis(250), async {
            loop {
                match runtime.claim_prepare(ip).await {
                    Ok(claim) => return claim,
                    Err(ReceiveSessionError::Conflict) => tokio::task::yield_now().await,
                    Err(other) => panic!("unexpected active slot result: {other:?}"),
                }
            }
        })
        .await
        .ok();
        let escaped = premature.is_some();
        drop(publication_gate);
        expiry.await.unwrap();
        if let Some(mut premature) = premature {
            premature.guard.decline().await.unwrap();
        }
        assert!(
            !escaped,
            "B claimed a slot while A authority was still awaiting"
        );
        assert_eq!(lifecycle.outcome(), PrepareOutcome::Expired);
        let mut next = runtime.claim_prepare(ip).await.unwrap();
        assert_ne!(next.session_id, "a");
        next.guard.decline().await.unwrap();
    }

    #[tokio::test]
    async fn pending_expiry_of_stale_guard_cannot_claim_replacement_as_expired() {
        let (runtime, mut events) = state("replacement-b");
        let mut stale = PendingSessionGuard::new(runtime.clone(), "a".into());
        let lifecycle = stale.lifecycle.clone();
        assert_eq!(stale.expire(true).await, PrepareExpiry::Stale);
        assert_eq!(lifecycle.outcome(), PrepareOutcome::Aborted);
        assert!(
            matches!(runtime.slot.lock().await.as_ref(), Some(SessionStateV2::Pending(pending)) if pending.session_id == "replacement-b")
        );
        assert!(
            matches!(events.recv().await.unwrap(), ServerEventV2::PrepareUploadAborted { session_id, .. } if session_id == "a")
        );
    }

    #[tokio::test]
    async fn pending_expiry_preserves_exact_cancellation_that_already_won_the_slot() {
        let (runtime, mut events) = state("a");
        let mut guard = PendingSessionGuard::new(runtime.clone(), "a".into());
        let lifecycle = guard.lifecycle.clone();
        assert!(runtime.cancel_from_application("a").await);
        assert_eq!(guard.expire(true).await, PrepareExpiry::Cancelled);
        assert_eq!(lifecycle.outcome(), PrepareOutcome::Aborted);
        assert!(runtime.slot.lock().await.is_none());
        assert!(
            matches!(events.recv().await.unwrap(), ServerEventV2::PrepareUploadAborted { session_id, .. } if session_id == "a")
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

    async fn accept_two() -> (Arc<ReceiveSessionRuntime>, mpsc::Receiver<ServerEventV2>) {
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

    async fn active_authority(v2: &ReceiveSessionRuntime) -> Arc<ActiveSessionLifecycle> {
        let slot = v2.slot.lock().await;
        let Some(SessionStateV2::Active(session)) = slot.as_ref() else {
            panic!("expected active slot")
        };
        session.lifecycle.clone()
    }

    #[tokio::test(flavor = "multi_thread", worker_threads = 2)]
    async fn active_cancellation_cannot_release_slot_before_its_authority_is_published() {
        let (runtime, mut events) = accept_two().await;
        let lifecycle = active_authority(&runtime).await;
        let observed = lifecycle.subscribe();
        let publication_gate = observed.borrow();
        assert_eq!(*publication_gate, ActiveSessionOutcome::Receiving);
        let ip = PeerIp {
            ip: "127.0.0.1".parse().unwrap(),
            scope_id: None,
        };
        let cancellation = tokio::spawn({
            let runtime = runtime.clone();
            async move { runtime.cancel_from_sender(ip, Some("session-a")).await }
        });
        let premature = tokio::time::timeout(Duration::from_millis(250), async {
            loop {
                match runtime.claim_prepare(ip).await {
                    Ok(claim) => return claim,
                    Err(ReceiveSessionError::Conflict) => tokio::task::yield_now().await,
                    Err(other) => panic!("unexpected active slot result: {other:?}"),
                }
            }
        })
        .await
        .ok();
        let escaped = premature.is_some();
        drop(publication_gate);
        assert!(cancellation.await.unwrap());
        if let Some(mut premature) = premature {
            premature.guard.decline().await.unwrap();
        }
        assert!(
            !escaped,
            "B claimed before active A's terminal was published"
        );
        assert_eq!(
            lifecycle.outcome(),
            ActiveSessionOutcome::Ended(SessionEndReasonV2::Cancelled)
        );
        assert!(matches!(
            events.recv().await.unwrap(),
            ServerEventV2::SessionEnd { session_id, reason: SessionEndReasonV2::Cancelled, authority: SessionEndAuthority::Active(exact) }
            if session_id == "session-a" && Arc::ptr_eq(&exact, &lifecycle)
        ));
        let mut b = runtime.claim_prepare(ip).await.unwrap();
        assert_ne!(b.session_id, "session-a");
        b.guard.decline().await.unwrap();
        lifecycle.settle(None);
        assert_eq!(
            lifecycle.outcome(),
            ActiveSessionOutcome::Ended(SessionEndReasonV2::Cancelled)
        );
    }

    async fn start_attempt(
        v2: Arc<ReceiveSessionRuntime>,
        file: &str,
        attempt: &str,
    ) -> UploadGuard {
        let number = {
            let mut slot = v2.slot.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_mut() else {
                panic!()
            };
            let value = session.files.get_mut(file).unwrap();
            value.status = FileStatusV2::InProgress;
            value.attempt_id = Some(attempt.to_string());
            value.attempts += 1;
            session.idle_deadline = None;
            session.changed.notify_one();
            value.attempts
        };
        UploadGuard::new(
            v2,
            "session-a".into(),
            file.into(),
            attempt.into(),
            number,
            RECEIVE_WORK.try_acquire().unwrap(),
        )
    }

    #[tokio::test]
    async fn expired_first_upload_releases_exact_slot_and_only_known_tokens_observe_cancel() {
        let (v2, mut events) = accept_two().await;
        let lifecycle = active_authority(&v2).await;
        {
            let mut slot = v2.slot.lock().await;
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
            matches!(event, ServerEventV2::SessionEnd { session_id, reason: SessionEndReasonV2::Expired, authority: SessionEndAuthority::Active(exact) } if session_id == "session-a" && Arc::ptr_eq(&exact, &lifecycle))
        );
        assert_eq!(
            lifecycle.outcome(),
            ActiveSessionOutcome::Ended(SessionEndReasonV2::Expired)
        );
        assert!(v2.slot.lock().await.is_none());
        let ip = PeerIp {
            ip: "127.0.0.1".parse().unwrap(),
            scope_id: None,
        };
        assert!(matches!(
            cancelled_or_invalid(&v2, "session-a", ip, "file-1", "token-file-1").await,
            ReceiveSessionError::Expired
        ));
        assert!(matches!(
            cancelled_or_invalid(&v2, "session-a", ip, "file-1", "forged").await,
            ReceiveSessionError::InvalidToken
        ));
        assert!(events.try_recv().is_err());
    }

    #[tokio::test]
    async fn no_idle_expiry_while_uploading_or_publishing_then_new_deadline_for_retry() {
        let (v2, mut events) = accept_two().await;
        let mut guard = start_attempt(v2.clone(), "file-1", "attempt").await;
        {
            let slot = v2.slot.lock().await;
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
            let mut slot = v2.slot.lock().await;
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
        assert!(v2.slot.lock().await.is_none());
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
        assert!(matches!(result, Err(ReceiveSessionError::UploadCancelled)));
        assert_eq!(
            outcome_rx.await.unwrap(),
            Err(ReceiveError::CancelledByReceiver)
        );
        assert!(v2.slot.lock().await.is_none());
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
        let lifecycle = active_authority(&v2).await;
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
        assert_eq!(lifecycle.outcome(), ActiveSessionOutcome::Receiving);
        {
            let slot = v2.slot.lock().await;
            let Some(SessionStateV2::Active(session)) = slot.as_ref() else {
                panic!("publication lost its slot")
            };
            assert_eq!(session.files["file-1"].status, FileStatusV2::Publishing);
            assert_eq!(session.files["file-2"].status, FileStatusV2::Failed);
        }
        assert_eq!(coordinator.await.unwrap().unwrap(), SaveResult::Failed);
        assert!(pub_tx.send(Ok(())).is_err());
        assert!(v2.slot.lock().await.is_none());
        assert_eq!(lifecycle.outcome(), ActiveSessionOutcome::RetiredLocally);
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
        let slot = v2.slot.lock().await;
        let Some(SessionStateV2::Active(session)) = slot.as_ref() else {
            panic!()
        };
        assert_eq!(session.files["file-1"].status, FileStatusV2::Finished);
        assert_eq!(session.files["file-2"].status, FileStatusV2::Pending);
    }

    #[tokio::test]
    async fn terminal_copy_retry_is_single_and_stops_with_generation() {
        let (event_tx, mut events) = mpsc::channel(1);
        let shutdown = CancellationToken::new();
        let runtime =
            ReceiveSessionRuntime::new(event_tx.clone(), shutdown.clone(), Duration::from_secs(30));
        event_tx
            .try_send(ServerEventV2::ListenerFailed {
                error: "fixture".into(),
            })
            .unwrap();
        let a = PrepareLifecycle::new().begin_active_session();
        a.settle(Some(SessionEndReasonV2::Finished));
        emit_active_terminal(&runtime, "a", a.clone());
        assert_eq!(runtime.terminal_copy_retry.available_permits(), 0);
        let b = PrepareLifecycle::new().begin_active_session();
        b.settle(Some(SessionEndReasonV2::Cancelled));
        emit_active_terminal(&runtime, "b", b.clone());
        assert_eq!(runtime.terminal_copy_retry.available_permits(), 0);
        assert_eq!(Arc::strong_count(&runtime.terminal_copy_retry), 2);
        shutdown.cancel();
        let permit = tokio::time::timeout(
            Duration::from_secs(1),
            runtime.terminal_copy_retry.clone().acquire_owned(),
        )
        .await
        .unwrap()
        .unwrap();
        drop(permit);
        assert_eq!(runtime.terminal_copy_retry.available_permits(), 1);
        assert!(matches!(
            events.try_recv().unwrap(),
            ServerEventV2::ListenerFailed { .. }
        ));
        assert!(matches!(
            events.try_recv(),
            Err(mpsc::error::TryRecvError::Empty)
        ));
        assert_eq!(
            a.outcome(),
            ActiveSessionOutcome::Ended(SessionEndReasonV2::Finished)
        );
        assert_eq!(
            b.outcome(),
            ActiveSessionOutcome::Ended(SessionEndReasonV2::Cancelled)
        );
    }

    #[tokio::test]
    async fn runtime_claims_only_accepted_files_and_issues_new_attempt_for_retry() {
        let (event_tx, mut events) = mpsc::channel(4);
        let runtime =
            ReceiveSessionRuntime::new(event_tx, CancellationToken::new(), Duration::from_secs(10));
        let ip = PeerIp {
            ip: "127.0.0.1".parse().unwrap(),
            scope_id: None,
        };
        let other = PeerIp {
            ip: "127.0.0.2".parse().unwrap(),
            scope_id: None,
        };
        let PrepareClaim {
            session_id,
            mut guard,
            ..
        } = runtime.claim_prepare(ip).await.unwrap();
        assert!(matches!(
            runtime.claim_prepare(other).await,
            Err(ReceiveSessionError::Conflict)
        ));
        assert!(!runtime.cancel_from_sender(other, None).await);
        let tokens = guard
            .accept(
                HashMap::from([
                    ("accepted".into(), session_file("accepted").dto),
                    ("declined".into(), session_file("declined").dto),
                ]),
                HashSet::from(["accepted".into()]),
            )
            .await
            .unwrap()
            .unwrap();
        assert_eq!(tokens.len(), 1);
        let token = &tokens["accepted"];
        assert!(matches!(
            runtime
                .claim_upload(&session_id, "declined", token, ip)
                .await,
            Err(ReceiveSessionError::InvalidToken)
        ));
        assert!(matches!(
            runtime
                .claim_upload(&session_id, "accepted", token, other)
                .await,
            Err(ReceiveSessionError::InvalidToken)
        ));
        let first = runtime
            .claim_upload(&session_id, "accepted", token, ip)
            .await
            .unwrap();
        assert!(matches!(
            runtime
                .claim_upload(&session_id, "accepted", token, ip)
                .await,
            Err(ReceiveSessionError::InvalidToken)
        ));
        let UploadClaim {
            attempt_id: first_id,
            guard: mut first_guard,
            ..
        } = first;
        first_guard.finish(SaveResult::HashMismatch).await;
        let UploadClaim {
            attempt_id: retry_id,
            guard: mut retry_guard,
            ..
        } = runtime
            .claim_upload(&session_id, "accepted", token, ip)
            .await
            .unwrap();
        assert_ne!(first_id, retry_id);
        retry_guard.finish(SaveResult::Success).await;
        assert!(
            matches!(events.recv().await.unwrap(), ServerEventV2::SessionEnd {
            session_id: ended, reason: SessionEndReasonV2::Finished, ..
        } if ended == session_id)
        );
        assert!(runtime.slot.lock().await.is_none());
        assert!(events.try_recv().is_err());
    }

    #[tokio::test]
    async fn runtime_pending_cancel_is_bound_to_the_peer_and_cannot_be_accepted() {
        let (event_tx, mut events) = mpsc::channel(4);
        let runtime =
            ReceiveSessionRuntime::new(event_tx, CancellationToken::new(), Duration::from_secs(10));
        let ip = PeerIp {
            ip: "127.0.0.1".parse().unwrap(),
            scope_id: None,
        };
        let other = PeerIp {
            ip: "127.0.0.2".parse().unwrap(),
            scope_id: None,
        };
        let PrepareClaim {
            session_id,
            cancel,
            mut guard,
            ..
        } = runtime.claim_prepare(ip).await.unwrap();
        assert!(!runtime.cancel_from_sender(other, None).await);
        assert!(!runtime.cancel_from_sender(ip, Some("stale")).await);
        assert!(!cancel.is_cancelled());
        assert!(runtime.cancel_from_sender(ip, None).await);
        assert!(cancel.is_cancelled());
        assert!(matches!(
            guard
                .accept(
                    HashMap::from([("accepted".into(), session_file("accepted").dto)]),
                    HashSet::from(["accepted".into()]),
                )
                .await,
            Err(ReceiveSessionError::PrepareCancelled)
        ));
        drop(guard);
        let event = tokio::time::timeout(Duration::from_secs(1), events.recv())
            .await
            .unwrap()
            .unwrap();
        assert!(
            matches!(event, ServerEventV2::PrepareUploadAborted { session_id: aborted, .. } if aborted == session_id)
        );
        assert!(runtime.slot.lock().await.is_none());
    }
}
