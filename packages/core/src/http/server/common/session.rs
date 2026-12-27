use crate::http::server::v2::ActiveSessionLifecycle;
use crate::http::server::PeerIp;
use crate::model::transfer::FileDto;
use sha2::{Digest, Sha256};
use std::collections::{HashMap, HashSet};
use std::sync::Arc;
use std::time::{Duration, Instant};
use tokio::sync::Notify;
use tokio::time::Instant as TokioInstant;
use tokio_util::sync::CancellationToken;

/// State of the single v2 upload session slot.
pub(crate) enum SessionStateV2 {
    /// A prepare-upload request is waiting for the application's decision.
    Pending(PendingSessionV2),

    /// An accepted upload session.
    Active(UploadSessionV2),
}

/// A prepare-upload request that is waiting for the application's decision.
///
/// Senders on protocol 2.0/2.1/2.2 do not know the session ID before the
/// prepare-upload response, so they cancel the pending request with a
/// session-less `POST /cancel` from the same address; `cancel` interrupts
/// the waiting request handler.
pub(crate) struct PendingSessionV2 {
    pub(crate) session_id: String,

    /// The IP address of the sender. Only this address may cancel the request.
    pub(crate) sender_ip: PeerIp,

    pub(crate) cancel: CancellationToken,
}

pub(crate) struct UploadSessionV2 {
    pub(crate) session_id: String,
    pub(crate) lifecycle: Arc<ActiveSessionLifecycle>,

    /// The IP address of the sender. Uploads are only accepted from this address.
    pub(crate) sender_ip: PeerIp,

    /// The accepted files, mapped by file ID.
    pub(crate) files: HashMap<String, SessionFileV2>,
    /// Stops already-running uploads when the session is cancelled.
    pub(crate) cancel: CancellationToken,

    /// A deadline only when no file attempt is in progress or publishing.
    /// Reset when the last attempt ends, not on unauthenticated traffic.
    pub(crate) idle_deadline: Option<TokioInstant>,
    pub(crate) changed: Arc<Notify>,
    /// Local cancellation already closed the app's UI; preserve the existing
    /// no-SessionEnd contract for that path.
    pub(crate) notify_cancel: bool,
}

impl UploadSessionV2 {
    pub(crate) fn has_publication(&self) -> bool {
        self.files
            .values()
            .any(|file| file.status == FileStatusV2::Publishing)
    }

    pub(crate) fn has_active_attempt(&self) -> bool {
        self.files.values().any(|file| {
            matches!(
                file.status,
                FileStatusV2::InProgress | FileStatusV2::Publishing
            )
        })
    }

    /// Whether all files reached a final state.
    pub(crate) fn is_complete(&self) -> bool {
        self.files
            .values()
            .all(|file| matches!(file.status, FileStatusV2::Finished | FileStatusV2::Failed))
    }
}

/// Short-lived, bounded proof of accepted upload tokens for a locally
/// cancelled session. Queued uploads can observe cancellation too.
pub(crate) struct CancelledUploadSession {
    sender_ip: PeerIp,
    cancelled_at: Instant,
    tokens: HashSet<[u8; 32]>,
    pub(crate) expired: bool,
}

impl CancelledUploadSession {
    pub(crate) fn from_session(session: &UploadSessionV2) -> Self {
        const MAX_CANCELLED_FILE_TOKENS: usize = 16_384;
        let tokens = session
            .files
            .iter()
            .filter(|(_, file)| {
                matches!(
                    file.status,
                    FileStatusV2::Pending | FileStatusV2::InProgress | FileStatusV2::Publishing
                )
            })
            .take(MAX_CANCELLED_FILE_TOKENS)
            .map(|(id, file)| upload_token_digest(id, &file.token))
            .collect();
        Self {
            sender_ip: session.sender_ip,
            cancelled_at: Instant::now(),
            tokens,
            expired: false,
        }
    }

    pub(crate) fn expired_from_session(session: &UploadSessionV2) -> Self {
        let mut entry = Self::from_session(session);
        entry.expired = true;
        entry
    }

    pub(crate) fn matches(&self, ip: PeerIp, file_id: &str, token: &str) -> bool {
        self.sender_ip == ip
            && self.cancelled_at.elapsed() <= Duration::from_secs(30)
            && self.tokens.contains(&upload_token_digest(file_id, token))
    }
}

fn upload_token_digest(file_id: &str, token: &str) -> [u8; 32] {
    let mut hash = Sha256::new();
    hash.update((file_id.len() as u64).to_be_bytes());
    hash.update(file_id.as_bytes());
    hash.update(token.as_bytes());
    hash.finalize().into()
}

pub(crate) struct SessionFileV2 {
    pub(crate) dto: FileDto,

    /// The file-specific token required for the upload request.
    pub(crate) token: String,

    pub(crate) status: FileStatusV2,

    /// Number of upload requests started for this file.
    /// Limits how often a checksum mismatch resets the file to
    /// [FileStatusV2::Pending] for a retry.
    pub(crate) attempts: u8,

    /// Receiver-generated ID guarding the responder, publication and guard
    /// cleanup against a stale attempt for the same remote file ID.
    pub(crate) attempt_id: Option<String>,
}

#[derive(Clone, Copy, Debug, Eq, PartialEq)]
pub(crate) enum FileStatusV2 {
    Pending,
    InProgress,
    /// A validated write has irrevocably acquired the publication grant.
    /// Cancellation cannot discard it; only the publication result ends it.
    Publishing,
    Finished,
    Failed,
}
