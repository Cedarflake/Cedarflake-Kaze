use thiserror::Error;

pub mod client;
pub mod dto;
pub mod dto_v2;
pub mod server;
pub mod state;

#[derive(Debug, Error)]
#[error("{status};{message:?}")]
pub struct StatusCodeError {
    pub status: u16,
    pub message: Option<String>,
}

/// The two v2 responses whose status alone is ambiguous. Keep the exact
/// legacy wire discriminators here, before adapters format any diagnostics.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum UploadRejection {
    Capacity,
    CancelledByReceiver,
}

impl StatusCodeError {
    pub fn upload_rejection(&self) -> Option<UploadRejection> {
        match (self.status, self.message.as_deref()) {
            (410, Some("Upload cancelled by receiver")) => {
                Some(UploadRejection::CancelledByReceiver)
            }
            (503, Some("Status code: 503 Service Unavailable")) => Some(UploadRejection::Capacity),
            _ => None,
        }
    }
}
