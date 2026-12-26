use crate::http::dto_v2::RegisterDtoV2;
use crate::http::server::common::save::FileUploadTarget;
use crate::http::server::PeerIp;
use crate::model::transfer::FileDto;
use std::collections::{HashMap, HashSet};
use std::sync::{Arc, Mutex, OnceLock};
use tokio::sync::{oneshot, watch};

/// Authoritative result of one exact pending prepare, independent of event
/// delivery or the application taking its decision responder.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum PrepareOutcome {
    AwaitingDecision,
    Accepted,
    Declined,
    Expired,
    Aborted,
}

/// One bounded authority carried by the prepare and its optional queue
/// notification. The observer retains the latest outcome even if its event
/// queue is full, without detached send tasks or a global terminal ledger.
#[derive(Debug)]
pub struct PrepareLifecycle {
    outcome: watch::Sender<PrepareOutcome>,
    terminal_delivered: Mutex<bool>,
    active: OnceLock<Arc<ActiveSessionLifecycle>>,
}

impl PrepareLifecycle {
    pub(crate) fn new() -> Arc<Self> {
        let (outcome, _) = watch::channel(PrepareOutcome::AwaitingDecision);
        Arc::new(Self {
            outcome,
            terminal_delivered: Mutex::new(false),
            active: OnceLock::new(),
        })
    }

    /// The accepted ordinary upload has a separate terminal authority.
    /// Begin it under the exact pending slot lock before publishing Accepted.
    pub(crate) fn begin_active_session(&self) -> Arc<ActiveSessionLifecycle> {
        self.active.get_or_init(ActiveSessionLifecycle::new).clone()
    }

    /// Inline acceptance and declined/aborted requests never start a session.
    /// A presented observer can retain this authority after prepare settles.
    pub fn active_session(&self) -> Option<Arc<ActiveSessionLifecycle>> {
        self.active.get().cloned()
    }

    pub fn outcome(&self) -> PrepareOutcome {
        *self.outcome.borrow()
    }

    /// Consumers can await settlement without holding a watch read guard
    /// across an await or delaying the native slot's outcome publication.
    pub async fn wait_for_settlement(&self) {
        let mut outcome = self.outcome.subscribe();
        let awaiting = *outcome.borrow_and_update() == PrepareOutcome::AwaitingDecision;
        if awaiting {
            let _ = outcome.changed().await;
        }
    }

    #[cfg(test)]
    pub(crate) fn subscribe(&self) -> watch::Receiver<PrepareOutcome> {
        self.outcome.subscribe()
    }

    /// The native pending guard is the sole writer; later callbacks cannot
    /// overwrite an already-settled decision.
    pub(crate) fn settle(&self, outcome: PrepareOutcome) {
        self.outcome.send_if_modified(|current| {
            if *current != PrepareOutcome::AwaitingDecision {
                return false;
            }
            *current = outcome;
            true
        });
    }

    /// Call only for a request actually presented by this observer. A
    /// successful exact delivery claims the terminal notification; a failed
    /// sink does not consume the authoritative state or the right to notify.
    pub fn deliver_terminal_once(&self, emit: impl FnOnce() -> bool) -> bool {
        if !matches!(
            self.outcome(),
            PrepareOutcome::Expired | PrepareOutcome::Aborted
        ) {
            return false;
        }
        let mut delivered = self
            .terminal_delivered
            .lock()
            .unwrap_or_else(|error| error.into_inner());
        if *delivered {
            return true;
        }
        if !emit() {
            return false;
        }
        *delivered = true;
        true
    }
}

/// The terminal outcome of one exact, accepted ordinary upload session.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ActiveSessionOutcome {
    Receiving,
    Ended(SessionEndReasonV2),
    /// A local cancellation already belongs to the application's UI.
    RetiredLocally,
}

/// Held by the exact active slot and the observer that presented its prepare.
/// Terminal authority survives a full event queue without global retention.
#[derive(Debug)]
pub struct ActiveSessionLifecycle {
    outcome: watch::Sender<ActiveSessionOutcome>,
    terminal_delivered: Mutex<bool>,
}

impl ActiveSessionLifecycle {
    fn new() -> Arc<Self> {
        let (outcome, _) = watch::channel(ActiveSessionOutcome::Receiving);
        Arc::new(Self {
            outcome,
            terminal_delivered: Mutex::new(false),
        })
    }

    pub fn outcome(&self) -> ActiveSessionOutcome {
        *self.outcome.borrow()
    }

    pub async fn wait_for_settlement(&self) {
        let mut outcome = self.outcome.subscribe();
        let receiving = *outcome.borrow_and_update() == ActiveSessionOutcome::Receiving;
        if receiving {
            let _ = outcome.changed().await;
        }
    }

    #[cfg(test)]
    pub(crate) fn subscribe(&self) -> watch::Receiver<ActiveSessionOutcome> {
        self.outcome.subscribe()
    }

    /// Only the exact active slot can settle; publish before releasing it.
    pub(crate) fn settle(&self, reason: Option<SessionEndReasonV2>) {
        self.outcome.send_if_modified(|current| {
            if *current != ActiveSessionOutcome::Receiving {
                return false;
            }
            *current = reason.map_or(
                ActiveSessionOutcome::RetiredLocally,
                ActiveSessionOutcome::Ended,
            );
            true
        });
    }

    /// A failed delivery never consumes the one terminal notification.
    pub fn deliver_terminal_once(&self, emit: impl FnOnce() -> bool) -> bool {
        if !matches!(self.outcome(), ActiveSessionOutcome::Ended(_)) {
            return false;
        }
        let mut delivered = self
            .terminal_delivered
            .lock()
            .unwrap_or_else(|error| error.into_inner());
        if *delivered {
            return true;
        }
        if !emit() {
            return false;
        }
        *delivered = true;
        true
    }
}

/// Queue copies carry their exact authority, never an unbound terminal ID.
#[derive(Debug)]
pub enum SessionEndAuthority {
    Pending(Arc<PrepareLifecycle>),
    Active(Arc<ActiveSessionLifecycle>),
}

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

        /// Reliable exact decision authority even if a queued event expires.
        lifecycle: Arc<PrepareLifecycle>,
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

        /// The exact native lifecycle retaining this outcome.
        authority: SessionEndAuthority,
    },

    /// A prepare-upload request was aborted before a session was created,
    /// e.g. the sender disconnected while the application was still deciding.
    /// The `decision_tx` of the [ServerEventV2::PrepareUpload] with the same
    /// session ID is dead; answering it has no effect.
    PrepareUploadAborted {
        /// The session ID of the aborted prepare-upload request.
        session_id: String,
        lifecycle: Arc<PrepareLifecycle>,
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

    /// A pending decision or an accepted idle session expired without progress.
    Expired,
}

#[cfg(test)]
mod prepare_lifecycle_tests {
    use super::*;

    #[test]
    fn retained_outcome_and_successful_delivery_cannot_be_replaced_or_claimed_by_failure() {
        let lifecycle = PrepareLifecycle::new();
        lifecycle.settle(PrepareOutcome::Expired);
        lifecycle.settle(PrepareOutcome::Accepted);
        let latest = lifecycle.subscribe();
        assert_eq!(*latest.borrow(), PrepareOutcome::Expired);
        let mut attempts = 0;
        assert!(!lifecycle.deliver_terminal_once(|| {
            attempts += 1;
            false
        }));
        assert!(lifecycle.deliver_terminal_once(|| {
            attempts += 1;
            true
        }));
        assert!(lifecycle.deliver_terminal_once(|| panic!("duplicate terminal was routed")));
        assert_eq!(attempts, 2);
    }

    #[test]
    fn normal_decision_settlement_never_claims_a_failure_notification() {
        for outcome in [PrepareOutcome::Accepted, PrepareOutcome::Declined] {
            let lifecycle = PrepareLifecycle::new();
            lifecycle.settle(outcome);
            assert_eq!(*lifecycle.subscribe().borrow(), outcome);
            assert!(!lifecycle
                .deliver_terminal_once(|| panic!("normal decision generated a terminal failure")));
        }
    }
}
