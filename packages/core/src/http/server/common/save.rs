use crate::crypto;
use bytes::Bytes;
use http_body_util::BodyExt;
use hyper::body::Incoming;
use hyper::Request;
use std::future::Future;
use std::path::PathBuf;
use tokio::sync::{mpsc, oneshot};
use tokio_util::sync::CancellationToken;

/// Channel capacity for file upload chunks (provides backpressure).
const UPLOAD_CHANNEL_CAPACITY: usize = 16;

/// Size of the write buffer that coalesces incoming body chunks (typically one
/// TLS record, ~16 KiB) into larger file writes.
const WRITE_BUFFER_SIZE: usize = 512 * 1024;

/// Where the content of an uploaded file should go, decided by the application.
#[derive(Debug)]
pub enum FileUploadTarget {
    /// The application consumes the binary chunks itself.
    ///
    /// The server forwards chunks into `binary_tx` and closes it at end of file.
    /// The application should compare the number of received bytes with `file.size`
    /// and report the result on the sender side of `result_rx` which determines
    /// the HTTP response (200 on `Ok`, 500 on `Err` or when the sender is dropped).
    ///
    /// Note: the checksum is only verified after the application reported its
    /// result, so a checksum mismatch is not observable by the application here
    /// (unlike [FileUploadTarget::Path] and [FileUploadTarget::Fd]).
    Stream {
        /// Channel the server sends the binary chunks of the file into.
        binary_tx: mpsc::Sender<Bytes>,

        /// Channel on which the application reports whether the file was
        /// processed successfully.
        result_rx: oneshot::Receiver<Result<(), String>>,
    },

    /// The server writes the file to this path (created or truncated)
    /// and reports the result on `result_tx`.
    ///
    /// Timestamps provided in the sender's file metadata are applied to the
    /// written file, so the application does not need to set them itself.
    Path {
        /// The path to write the file to.
        path: PathBuf,

        /// Channel on which the server reports whether the file was saved
        /// successfully, including the checksum verification if one was given.
        result_tx: oneshot::Sender<Result<(), String>>,

        /// Optional channel on which the server reports the number of bytes
        /// written so far. Events are dropped when the channel is full.
        progress_tx: Option<mpsc::Sender<u64>>,

        /// When supplied, the application must acknowledge actual publication
        /// after the server reports a complete, verified write and grants
        /// publication. The HTTP response does not succeed before this ack.
        publication_rx: Option<oneshot::Receiver<Result<(), String>>>,
    },

    /// The server writes the file to this raw file descriptor (Android only)
    /// and reports the result on `result_tx`.
    ///
    /// Timestamps provided in the sender's file metadata are applied through
    /// the descriptor, which also covers SAF documents that have no path.
    #[cfg(target_os = "android")]
    Fd {
        /// The raw file descriptor to write the file to.
        /// Ownership is transferred; the descriptor is closed after writing.
        fd: std::os::fd::OwnedFd,

        /// Channel on which the server reports whether the file was saved
        /// successfully, including the checksum verification if one was given.
        result_tx: oneshot::Sender<Result<(), String>>,

        /// Optional channel on which the server reports the number of bytes
        /// written so far. Events are dropped when the channel is full.
        progress_tx: Option<mpsc::Sender<u64>>,

        /// When supplied, the application must acknowledge actual publication
        /// after the server reports a complete, verified write and grants
        /// publication. The HTTP response does not succeed before this ack.
        publication_rx: Option<oneshot::Receiver<Result<(), String>>>,
    },
}

/// The sender-provided timestamps of an uploaded file, applied to the written
/// file for [FileUploadTarget::Path] and [FileUploadTarget::Fd].
#[derive(Debug, Clone, Copy, Default)]
pub(crate) struct FileTimestamps {
    pub modified: Option<std::time::SystemTime>,
    pub accessed: Option<std::time::SystemTime>,
}

impl FileTimestamps {
    fn is_empty(&self) -> bool {
        self.modified.is_none() && self.accessed.is_none()
    }
}

/// Outcome of receiving an uploaded file.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum SaveResult {
    /// The file has been received and, if a checksum was given, it matched.
    Success,

    /// The body could not be read or the target failed to process it.
    Failed,

    /// The received bytes do not match the expected SHA-256 checksum.
    HashMismatch,
}

/// A fully drained write and its validation outcome. For Path/Fd the writer
/// has already closed the target. The caller must serialize the publication
/// grant with cancellation before notifying the app of a successful write.
/// Dropping this object without reporting the outcome makes the writer
/// notify the app of an abort, not success.
pub(crate) struct ValidatedSave {
    pub result: SaveResult,
    pub publication_rx: Option<oneshot::Receiver<Result<(), String>>>,
    outcome_tx: Option<oneshot::Sender<Result<(), String>>>,
    error: Option<String>,
}

impl ValidatedSave {
    pub(crate) fn report(mut self) -> Option<oneshot::Receiver<Result<(), String>>> {
        if let Some(outcome_tx) = self.outcome_tx.take() {
            let _ = outcome_tx.send(self.error.take().map_or(Ok(()), Err));
        }
        self.publication_rx.take()
    }

    pub(crate) fn abort(mut self, message: &str) {
        self.error = Some(message.to_string());
        drop(self.report());
    }
}

/// Forwards the body of `req` to `target` without granting publication.
pub(crate) async fn save_req_to_target(
    req: Request<Incoming>,
    target: FileUploadTarget,
    file_size: u64,
    expected_sha256: Option<&str>,
    timestamps: FileTimestamps,
    cancel: &CancellationToken,
) -> ValidatedSave {
    use sha2::{Digest, Sha256};

    // Resolve the target into a chunk sender and a result receiver.
    // Path/Fd writers own the application result channel until the writer has
    // closed the target. The HTTP handler supplies the validation outcome;
    // if Hyper drops this future, the writer still reports abort after release.
    let (binary_tx, result_rx, app_outcome_tx, publication_rx) = match target {
        FileUploadTarget::Stream {
            binary_tx,
            result_rx,
        } => (binary_tx, result_rx, None, None),
        FileUploadTarget::Path {
            path,
            result_tx,
            progress_tx,
            publication_rx,
        } => {
            let (binary_tx, result_rx, outcome_tx) = spawn_file_writer(
                async move {
                    tokio::fs::File::create(&path)
                        .await
                        .map_err(|e| format!("Failed to create {}: {e}", path.display()))
                },
                file_size,
                progress_tx,
                timestamps,
                result_tx,
                publication_rx.is_some(),
            );
            (binary_tx, result_rx, Some(outcome_tx), publication_rx)
        }
        #[cfg(target_os = "android")]
        FileUploadTarget::Fd {
            fd,
            result_tx,
            progress_tx,
            publication_rx,
        } => {
            let (binary_tx, result_rx, outcome_tx) = spawn_file_writer(
                async move {
                    // Ownership already lives in the target, so cancellation before
                    // writing (or while waiting for the target) also closes the FD.
                    let std_file = std::fs::File::from(fd);
                    Ok(tokio::fs::File::from_std(std_file))
                },
                file_size,
                progress_tx,
                timestamps,
                result_tx,
                false,
            );
            (binary_tx, result_rx, Some(outcome_tx), publication_rx)
        }
    };

    // Forward the request body to the target, hashing it on the way if requested.
    let mut hasher = expected_sha256.map(|_| Sha256::new());
    let mut body = req.into_body();
    let mut stream_error = false;
    loop {
        let frame = tokio::select! {
            biased;
            _ = cancel.cancelled() => { stream_error = true; break; }
            frame = body.frame() => frame,
        };
        let Some(frame) = frame else {
            break;
        };
        match frame {
            Ok(frame) => {
                let Ok(data) = frame.into_data() else {
                    continue; // ignore non-data frames (e.g. trailers)
                };
                if data.is_empty() {
                    continue;
                }
                if let Some(hasher) = &mut hasher {
                    hasher.update(&data);
                }
                let forwarded = tokio::select! {
                    biased;
                    _ = cancel.cancelled() => { stream_error = true; break; }
                    result = binary_tx.send(data) => result,
                };
                if forwarded.is_err() {
                    // The receiver is gone (dropped by the application or
                    // closed by the file writer after an error).
                    stream_error = true;
                    break;
                }
            }
            Err(err) => {
                tracing::warn!("Error reading upload body of file: {err:#}");
                stream_error = true;
                break;
            }
        }
    }

    // Signal end of file to the receiving side.
    drop(binary_tx);

    // Determine the outcome; `error` carries the reason for the application.
    let (result, error): (SaveResult, Option<String>) = 'outcome: {
        if stream_error || cancel.is_cancelled() {
            // The file writer (if any) fails with a size mismatch or its own
            // write error once the channel is closed; collect that reason.
            let error = match app_outcome_tx.is_some() {
                true => match result_rx.await {
                    Ok(Err(err)) => Some(err),
                    _ => None,
                },
                false => None,
            };
            break 'outcome (
                SaveResult::Failed,
                if error
                    .as_deref()
                    .is_some_and(|e| e.starts_with("Receive work durability uncertain:"))
                {
                    error
                } else if cancel.is_cancelled() {
                    Some("Upload cancelled by receiver".to_string())
                } else {
                    error.or(Some("Upload aborted".to_string()))
                },
            );
        }

        let received = if app_outcome_tx.is_some() {
            // Drain the internal writer before the app can retire its target.
            result_rx.await
        } else {
            tokio::select! {
                biased;
                _ = cancel.cancelled() => break 'outcome (SaveResult::Failed, Some("Upload cancelled by receiver".to_string())),
                result = result_rx => result,
            }
        };
        match received {
            Ok(Ok(())) => (),
            Ok(Err(err)) => {
                tracing::warn!("Failed to process file: {err}");
                break 'outcome (SaveResult::Failed, Some(err));
            }
            Err(_) => break 'outcome (SaveResult::Failed, Some("Upload aborted".to_string())),
        }

        if let (Some(hasher), Some(expected)) = (hasher, expected_sha256) {
            let actual = crypto::hash::to_hex(&hasher.finalize());
            if !actual.eq_ignore_ascii_case(expected) {
                tracing::warn!("Checksum mismatch: expected {expected}, got {actual}");
                break 'outcome (
                    SaveResult::HashMismatch,
                    Some("Checksum mismatch".to_string()),
                );
            }
        }

        if cancel.is_cancelled() {
            break 'outcome (
                SaveResult::Failed,
                Some("Upload cancelled by receiver".to_string()),
            );
        }
        (SaveResult::Success, None)
    };

    ValidatedSave {
        result,
        publication_rx,
        outcome_tx: app_outcome_tx,
        error,
    }
}

/// Spawns a task that writes incoming chunks to a file provided by `open`.
///
/// Returns the chunk sender, a writer result receiver, and a sender for
/// the validated HTTP outcome. The writer owns the app result channel,
/// including when the request handler is dropped while writing.
fn spawn_file_writer(
    open: impl Future<Output = Result<tokio::fs::File, String>> + Send + 'static,
    expected_size: u64,
    progress_tx: Option<mpsc::Sender<u64>>,
    timestamps: FileTimestamps,
    app_result_tx: oneshot::Sender<Result<(), String>>,
    require_durable_path: bool,
) -> (
    mpsc::Sender<Bytes>,
    oneshot::Receiver<Result<(), String>>,
    oneshot::Sender<Result<(), String>>,
) {
    let (binary_tx, mut binary_rx) = mpsc::channel::<Bytes>(UPLOAD_CHANNEL_CAPACITY);
    let (internal_tx, internal_rx) = oneshot::channel::<Result<(), String>>();
    let (outcome_tx, outcome_rx) = oneshot::channel::<Result<(), String>>();

    tokio::spawn(async move {
        let result = write_file_from_receiver(
            open,
            expected_size,
            &mut binary_rx,
            progress_tx,
            timestamps,
            require_durable_path,
        )
        .await;
        // Unblock the request handler if it is still sending chunks.
        binary_rx.close();
        let _ = internal_tx.send(result);
        // The file and descriptor have been released by the writer. Only now
        // is it safe for the app to retire or retry its target. Dropping the
        // HTTP request before validation is an abort, never a successful save.
        let outcome = outcome_rx
            .await
            .unwrap_or_else(|_| Err("Upload aborted".to_string()));
        let _ = app_result_tx.send(outcome);
    });

    (binary_tx, internal_rx, outcome_tx)
}

/// Writes all chunks received on `rx` to the file provided by `open`.
///
/// Fails if the total number of written bytes does not match `expected_size`
/// (e.g. the sender disconnected mid-transfer).
///
/// The file is truncated to the written size, so that a target that pointed at
/// a longer, pre-existing file cannot keep a tail of the old content.
///
/// The sender-provided `timestamps` are applied to the completely written
/// file. This happens on the still-open handle: an Android file descriptor has
/// no path to address the file by afterwards.
async fn write_file_from_receiver(
    open: impl Future<Output = Result<tokio::fs::File, String>>,
    expected_size: u64,
    rx: &mut mpsc::Receiver<Bytes>,
    progress_tx: Option<mpsc::Sender<u64>>,
    timestamps: FileTimestamps,
    require_durable_path: bool,
) -> Result<(), String> {
    use tokio::io::AsyncWriteExt;

    let mut file = tokio::io::BufWriter::with_capacity(WRITE_BUFFER_SIZE, open.await?);
    let mut written: u64 = 0;
    let result: Result<(), String> = async {
        while let Some(chunk) = rx.recv().await {
            written += chunk.len() as u64;
            if written > expected_size {
                return Err(format!(
                    "Expected {expected_size} bytes, received at least {written}"
                ));
            }
            file.write_all(&chunk)
                .await
                .map_err(|e| format!("Failed to write file: {e}"))?;
            if let Some(progress_tx) = &progress_tx {
                let _ = progress_tx.try_send(written);
            }
        }
        file.flush()
            .await
            .map_err(|e| format!("Failed to flush file: {e}"))?;
        if written != expected_size {
            return Err(format!(
                "Expected {expected_size} bytes, received {written}"
            ));
        }
        // Best-effort truncation for providers which ignore the "wt" mode.
        if let Err(e) = file.get_ref().set_len(written).await {
            if require_durable_path {
                return Err(format!(
                    "Receive work durability uncertain: could not set length: {e}"
                ));
            }
            tracing::warn!("Could not truncate file to {written} bytes: {e}");
        }
        if require_durable_path {
            file.get_ref()
                .sync_all()
                .await
                .map_err(|e| format!("Receive work durability uncertain: {e}"))?;
        }
        Ok(())
    }
    .await;
    // Drain pending Tokio blocking I/O on errors as well as success. Drop
    // unflushed BufWriter bytes deliberately when writing failed.
    let file = file.into_inner().into_std().await;
    if result.is_ok() && !timestamps.is_empty() {
        let mut times = std::fs::FileTimes::new();
        if let Some(modified) = timestamps.modified {
            times = times.set_modified(modified);
        }
        if let Some(accessed) = timestamps.accessed {
            times = times.set_accessed(accessed);
        }
        let outcome = tokio::task::spawn_blocking(move || file.set_times(times)).await;
        if let Ok(Err(e)) = outcome {
            tracing::warn!("Could not set file timestamps: {e}");
        }
    } else {
        drop(file);
    }
    result
}

#[cfg(test)]
mod writer_tests {
    use super::*;
    use std::time::Duration;

    /// Dropping the HTTP task must not tell the application to delete or
    /// reopen a destination whose writer has not even opened it yet.
    #[tokio::test]
    async fn handler_drop_reports_failure_only_after_writer_releases_target() {
        let path = std::env::temp_dir().join(format!("kaze-writer-{}", uuid::Uuid::new_v4()));
        let writer_path = path.clone();
        let (opening_tx, opening_rx) = oneshot::channel::<()>();
        let (gate_tx, gate_rx) = oneshot::channel::<()>();
        let (app_tx, mut app_rx) = oneshot::channel::<Result<(), String>>();
        let (binary, writer_result, validation) = spawn_file_writer(
            async move {
                let _ = opening_tx.send(());
                gate_rx.await.map_err(|_| "test gate dropped".to_string())?;
                tokio::fs::File::create(writer_path)
                    .await
                    .map_err(|e| e.to_string())
            },
            16,
            None,
            FileTimestamps::default(),
            app_tx,
            false,
        );
        opening_rx.await.unwrap();
        // Equivalent to the service future being dropped by Hyper.
        drop(binary);
        drop(writer_result);
        drop(validation);
        assert!(tokio::time::timeout(Duration::from_millis(50), &mut app_rx)
            .await
            .is_err());
        gate_tx.send(()).unwrap();
        let outcome = tokio::time::timeout(Duration::from_secs(5), app_rx)
            .await
            .unwrap()
            .unwrap();
        assert_eq!(outcome, Err("Upload aborted".to_string()));
        // Once signalled, the target can be cleaned without a late writer
        // reopening it. The gate prevents timing-dependent false passes.
        tokio::fs::remove_file(&path).await.unwrap();
        assert!(!path.exists());
    }
}

#[cfg(test)]
pub(crate) fn test_validated_save(
    outcome_tx: oneshot::Sender<Result<(), String>>,
    publication_rx: oneshot::Receiver<Result<(), String>>,
) -> ValidatedSave {
    ValidatedSave {
        result: SaveResult::Success,
        outcome_tx: Some(outcome_tx),
        publication_rx: Some(publication_rx),
        error: None,
    }
}
