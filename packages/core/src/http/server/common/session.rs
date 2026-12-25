use crate::http::server::PeerIp;
use crate::model::transfer::FileDto;
use sha2::{Digest, Sha256};
use std::collections::{HashMap, HashSet};
use std::time::{Duration, Instant};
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

    /// The IP address of the sender. Uploads are only accepted from this address.
    pub(crate) sender_ip: PeerIp,

    /// The accepted files, mapped by file ID.
    pub(crate) files: HashMap<String, SessionFileV2>,
    /// Stops already-running uploads when the session is cancelled.
    pub(crate) cancel: CancellationToken,
}

impl UploadSessionV2 {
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
                    FileStatusV2::Pending | FileStatusV2::InProgress
                )
            })
            .take(MAX_CANCELLED_FILE_TOKENS)
            .map(|(id, file)| upload_token_digest(id, &file.token))
            .collect();
        Self {
            sender_ip: session.sender_ip,
            cancelled_at: Instant::now(),
            tokens,
        }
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
}

#[derive(Clone, Copy, Debug, Eq, PartialEq)]
pub(crate) enum FileStatusV2 {
    Pending,
    InProgress,
    Finished,
    Failed,
}
