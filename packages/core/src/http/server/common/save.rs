use crate::crypto;
use bytes::Bytes;
use http_body_util::BodyExt;
use hyper::Request;
use hyper::body::Incoming;
use std::future::Future;
use std::path::PathBuf;
use std::sync::Arc;
use tokio::sync::{mpsc, oneshot};
use tokio_util::sync::CancellationToken;

/// Channel capacity for file upload chunks (provides backpressure).
const UPLOAD_CHANNEL_CAPACITY: usize = 16;

/// Size of the write buffer that coalesces incoming body chunks (typically one
/// TLS record, ~16 KiB) into larger file writes.
const WRITE_BUFFER_SIZE: usize = 512 * 1024;

/// Local write and validation results. The HTTP response and the subsequent
/// publication acknowledgement are separate from this ownership decision.
pub type ReceiveResult = Result<(), ReceiveError>;

#[derive(Debug, Clone, PartialEq, Eq, thiserror::Error)]
pub enum ReceiveError {
    #[error("Receive work durability uncertain: {0}")]
    DurabilityUncertain(String),
    #[error("Expected {expected} bytes, received {received}")]
    ShortBody { expected: u64, received: u64 },
    #[error("Upload aborted")]
    Aborted,
    #[error("Upload cancelled by receiver")]
    CancelledByReceiver,
    #[error("Upload stalled")]
    IdleTimeout,
    #[error("Checksum mismatch")]
    ChecksumMismatch,
    #[error("Checksum mismatch: retry limit reached")]
    ChecksumRetriesExhausted,
    #[error("{0}")]
    Failed(String),
}

/// Once the receiver hands off a target, a missing writer result cannot
/// distinguish an unwritten target from a complete copy awaiting validation.
pub async fn writer_outcome(result: oneshot::Receiver<ReceiveResult>) -> ReceiveResult {
    result.await.unwrap_or_else(|_| {
        Err(ReceiveError::DurabilityUncertain(
            "writer result unavailable".into(),
        ))
    })
}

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
        result_rx: oneshot::Receiver<ReceiveResult>,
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
        result_tx: oneshot::Sender<ReceiveResult>,

        /// Optional channel on which the server reports the number of bytes
        /// written so far. Events are dropped when the channel is full.
        progress_tx: Option<mpsc::Sender<u64>>,

        /// When supplied, the application must acknowledge actual publication
        /// after the server reports a complete, verified write and grants
        /// publication. The HTTP response does not succeed before this ack.
        publication_rx: Option<oneshot::Receiver<Result<(), String>>>,
    },

    /// An exclusively created or identity-checked file, already open. Keeping
    /// the handle avoids following a replacement at a previously checked path.
    Open {
        file: std::fs::File,
        result_tx: oneshot::Sender<ReceiveResult>,
        progress_tx: Option<mpsc::Sender<u64>>,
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
        result_tx: oneshot::Sender<ReceiveResult>,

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

    /// The body or destination made no forward progress within the idle window.
    IdleTimeout,

    /// The received bytes do not match the expected SHA-256 checksum.
    HashMismatch,
}

/// On success the writer has already closed the target. After a timeout the
/// writer retains the app channel until release. The caller serializes a publication
/// grant with cancellation before notifying the app of a successful write.
/// Dropping this object without reporting the outcome makes the writer
/// notify the app of an abort, not success.
pub(crate) struct ValidatedSave {
    pub result: SaveResult,
    pub publication_rx: Option<oneshot::Receiver<Result<(), String>>>,
    outcome_tx: Option<oneshot::Sender<ReceiveResult>>,
    error: Option<ReceiveError>,
}

impl ValidatedSave {
    pub(crate) fn report(mut self) -> Option<oneshot::Receiver<Result<(), String>>> {
        if let Some(outcome_tx) = self.outcome_tx.take() {
            let _ = outcome_tx.send(self.error.take().map_or(Ok(()), Err));
        }
        self.publication_rx.take()
    }

    pub(crate) fn abort(mut self, error: ReceiveError) {
        self.error = Some(error);
        drop(self.report());
    }
}

pub(crate) struct SaveOptions<'a> {
    pub file_size: u64,
    pub expected_sha256: Option<&'a str>,
    pub timestamps: FileTimestamps,
    pub idle: std::time::Duration,
    pub work: Arc<tokio::sync::SemaphorePermit<'static>>,
}

/// Forwards the body of `req` to `target` without granting publication.
pub(crate) async fn save_req_to_target(
    req: Request<Incoming>,
    target: FileUploadTarget,
    options: SaveOptions<'_>,
    cancel: &CancellationToken,
) -> ValidatedSave {
    use sha2::{Digest, Sha256};
    let SaveOptions {
        file_size,
        expected_sha256,
        timestamps,
        idle,
        work,
    } = options;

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
                work,
            );
            (binary_tx, result_rx, Some(outcome_tx), publication_rx)
        }
        FileUploadTarget::Open {
            file,
            result_tx,
            progress_tx,
            publication_rx,
        } => {
            let (binary_tx, result_rx, outcome_tx) = spawn_file_writer(
                async move { Ok(tokio::fs::File::from_std(file)) },
                file_size,
                progress_tx,
                timestamps,
                result_tx,
                true,
                work,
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
                work,
            );
            (binary_tx, result_rx, Some(outcome_tx), publication_rx)
        }
    };

    // Forward the request body to the target, hashing it on the way if requested.
    let mut hasher = expected_sha256.map(|_| Sha256::new());
    let mut body = req.into_body();
    let mut stream_error = false;
    let mut stalled = false;
    let mut deadline = tokio::time::Instant::now() + idle;
    loop {
        let frame = tokio::select! {
            biased;
            _ = cancel.cancelled() => { stream_error = true; break; }
            _ = tokio::time::sleep_until(deadline) => { stalled = true; break; }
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
                    _ = tokio::time::sleep_until(deadline) => { stalled = true; break; }
                    result = binary_tx.send(data) => result,
                };
                if forwarded.is_err() {
                    // The receiver is gone (dropped by the application or
                    // closed by the file writer after an error).
                    stream_error = true;
                    break;
                }
                deadline = tokio::time::Instant::now() + idle;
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
    let (result, error) = 'outcome: {
        let timed_out = || (SaveResult::IdleTimeout, Some(ReceiveError::IdleTimeout));
        if stalled {
            break 'outcome timed_out();
        }
        if stream_error || cancel.is_cancelled() {
            // The file writer (if any) fails with a size mismatch or its own
            // write error once the channel is closed; collect that reason.
            let error = match app_outcome_tx.is_some() {
                true => match tokio::time::timeout_at(deadline, result_rx).await {
                    Ok(Ok(Err(err))) => Some(err),
                    _ => None,
                },
                false => None,
            };
            break 'outcome (
                SaveResult::Failed,
                if matches!(error, Some(ReceiveError::DurabilityUncertain(_))) {
                    error
                } else if cancel.is_cancelled() {
                    Some(ReceiveError::CancelledByReceiver)
                } else {
                    error.or(Some(ReceiveError::Aborted))
                },
            );
        }

        let received = tokio::select! {
            biased;
            _ = cancel.cancelled(), if app_outcome_tx.is_none() =>
                break 'outcome (SaveResult::Failed, Some(ReceiveError::CancelledByReceiver)),
            _ = tokio::time::sleep_until(deadline) => break 'outcome timed_out(),
            result = result_rx => result,
        };
        match received {
            Ok(Ok(())) => (),
            Ok(Err(err)) => {
                tracing::warn!("Failed to process file: {err}");
                break 'outcome (SaveResult::Failed, Some(err));
            }
            Err(_) => break 'outcome (SaveResult::Failed, Some(ReceiveError::Aborted)),
        }

        if let (Some(hasher), Some(expected)) = (hasher, expected_sha256) {
            let actual = crypto::hash::to_hex(&hasher.finalize());
            if !actual.eq_ignore_ascii_case(expected) {
                tracing::warn!("Checksum mismatch: expected {expected}, got {actual}");
                break 'outcome (
                    SaveResult::HashMismatch,
                    Some(ReceiveError::ChecksumMismatch),
                );
            }
        }

        if cancel.is_cancelled() {
            break 'outcome (SaveResult::Failed, Some(ReceiveError::CancelledByReceiver));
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
    app_result_tx: oneshot::Sender<ReceiveResult>,
    require_durable_path: bool,
    work: Arc<tokio::sync::SemaphorePermit<'static>>,
) -> (
    mpsc::Sender<Bytes>,
    oneshot::Receiver<ReceiveResult>,
    oneshot::Sender<ReceiveResult>,
) {
    spawn_writer_task(
        move |mut binary_rx| async move {
            let _work = work;
            let result = write_file_from_receiver(
                open,
                expected_size,
                &mut binary_rx,
                progress_tx,
                timestamps,
                require_durable_path,
            )
            .await;
            binary_rx.close();
            result
        },
        app_result_tx,
    )
}

/// Owns the writer result and the request validation channels. Keeping this
/// boundary separate allows a test to block the exact durability operation
/// without changing real filesystem permissions or exhausting a disk.
fn spawn_writer_task<W, F>(
    write: W,
    app_result_tx: oneshot::Sender<ReceiveResult>,
) -> (
    mpsc::Sender<Bytes>,
    oneshot::Receiver<ReceiveResult>,
    oneshot::Sender<ReceiveResult>,
)
where
    W: FnOnce(mpsc::Receiver<Bytes>) -> F + Send + 'static,
    F: Future<Output = ReceiveResult> + Send + 'static,
{
    let (binary_tx, binary_rx) = mpsc::channel::<Bytes>(UPLOAD_CHANNEL_CAPACITY);
    let (internal_tx, internal_rx) = oneshot::channel::<ReceiveResult>();
    let (outcome_tx, outcome_rx) = oneshot::channel::<ReceiveResult>();

    tokio::spawn(async move {
        let result = write(binary_rx).await;
        // The handler may consume its internal result and then disappear
        // before reporting validation. Preserve writer uncertainty before
        // sending that result, not only if the internal send itself fails.
        let writer_error = result.as_ref().err().cloned();
        let _ = internal_tx.send(result);
        // The writer has released its target, but a complete write alone is
        // not a publication grant. In particular, an uncertain durable copy
        // must not be relabelled an ordinary cancel/abort which permits
        // the application to discard its owned staging file.
        let outcome = outcome_rx.await.unwrap_or(Err(ReceiveError::Aborted));
        let outcome = match writer_error {
            Some(error)
                if matches!(error, ReceiveError::DurabilityUncertain(_)) || outcome.is_ok() =>
            {
                Err(error)
            }
            _ => outcome,
        };
        let _ = app_result_tx.send(outcome);
    });

    (binary_tx, internal_rx, outcome_tx)
}
/// Write/flush the actual received chunks. The durable-path flag belongs to
/// this stage because a failure after the final bytes may leave a complete
/// or partially persisted app-owned work file.
async fn receive_file_chunks<W: tokio::io::AsyncWrite + Unpin>(
    writer: &mut W,
    expected_size: u64,
    rx: &mut mpsc::Receiver<Bytes>,
    progress_tx: Option<&mpsc::Sender<u64>>,
    require_durable_path: bool,
) -> Result<u64, ReceiveError> {
    use tokio::io::AsyncWriteExt;
    let mut written: u64 = 0;
    while let Some(chunk) = rx.recv().await {
        written += chunk.len() as u64;
        if written > expected_size {
            return Err(ReceiveError::Failed(format!(
                "Expected {expected_size} bytes, received at least {written}"
            )));
        }
        writer.write_all(&chunk).await.map_err(|e| {
            writer_stage_error("write", e, written, expected_size, require_durable_path)
        })?;
        if let Some(progress_tx) = progress_tx {
            let _ = progress_tx.try_send(written);
        }
    }
    writer.flush().await.map_err(|e| {
        writer_stage_error("flush", e, written, expected_size, require_durable_path)
    })?;
    if written != expected_size {
        return Err(ReceiveError::ShortBody {
            expected: expected_size,
            received: written,
        });
    }
    Ok(written)
}
/// A fully attempted last chunk or completed-body flush can have persisted
/// all or only some bytes. For an owned durable path, do not classify that
/// uncertainty as a proven partial target eligible for cleanup. A failure
/// before the complete byte count remains a normal incomplete write.
fn writer_stage_error(
    stage: &str,
    error: std::io::Error,
    attempted: u64,
    expected: u64,
    require_durable_path: bool,
) -> ReceiveError {
    if require_durable_path && attempted == expected {
        ReceiveError::DurabilityUncertain(format!("failed to {stage} file: {error}"))
    } else {
        ReceiveError::Failed(format!("Failed to {stage} file: {error}"))
    }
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
) -> ReceiveResult {
    let mut file = tokio::io::BufWriter::with_capacity(
        WRITE_BUFFER_SIZE,
        open.await.map_err(ReceiveError::Failed)?,
    );
    let result: ReceiveResult = async {
        let written = receive_file_chunks(
            &mut file,
            expected_size,
            rx,
            progress_tx.as_ref(),
            require_durable_path,
        )
        .await?;
        // Best-effort truncation for providers which ignore the "wt" mode.
        if let Err(e) = file.get_ref().set_len(written).await {
            if require_durable_path {
                return Err(ReceiveError::DurabilityUncertain(format!(
                    "could not set length: {e}"
                )));
            }
            tracing::warn!("Could not truncate file to {written} bytes: {e}");
        }
        if require_durable_path {
            file.get_ref()
                .sync_all()
                .await
                .map_err(|e| ReceiveError::DurabilityUncertain(e.to_string()))?;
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

    /// The writer has completely written the owned target and is blocked at
    /// its controlled durability operation while a stopped HTTP handler
    /// disappears. Its uncertainty must not be disguised as an ordinary
    /// abort: Dart would then discard the complete, uncertain copy.
    async fn uncertainty_after_drop(consume_internal: bool, explicit_cancel: bool) {
        use tokio::io::AsyncWriteExt;

        let path = std::env::temp_dir().join(format!("kaze-durability-{}", uuid::Uuid::new_v4()));
        let writer_path = path.clone();
        let contents = b"complete-verified-work";
        let (at_sync, sync_entered) = oneshot::channel::<()>();
        let (sync_release, sync_gate) = oneshot::channel::<()>();
        let (app_tx, mut app_rx) = oneshot::channel();
        let uncertainty = || ReceiveError::DurabilityUncertain("injected sync failure".into());
        let (binary, internal, outcome) = spawn_writer_task(
            move |mut rx| async move {
                let mut file = tokio::fs::File::create(writer_path).await.unwrap();
                while let Some(chunk) = rx.recv().await {
                    file.write_all(&chunk).await.unwrap();
                }
                file.flush().await.unwrap();
                at_sync.send(()).unwrap();
                // Model a durability syscall which cannot be canceled by
                // dropping the HTTP request. All actual fixture bytes exist.
                sync_gate.await.unwrap();
                file.sync_all().await.unwrap();
                drop(file);
                Err(uncertainty())
            },
            app_tx,
        );
        binary.send(Bytes::from_static(contents)).await.unwrap();
        drop(binary);
        sync_entered.await.unwrap();
        assert_eq!(tokio::fs::read(&path).await.unwrap(), contents);
        let mut result = Some(internal);
        let mut validation = Some(outcome);
        if !consume_internal {
            drop(result.take());
            drop(validation.take());
        }
        assert!(
            tokio::time::timeout(Duration::from_millis(30), &mut app_rx)
                .await
                .is_err(),
            "app must not retire a writer still blocked in its durability operation"
        );
        sync_release.send(()).unwrap();
        if consume_internal {
            assert_eq!(result.take().unwrap().await.unwrap(), Err(uncertainty()));
            assert!(tokio::time::timeout(Duration::from_millis(30), &mut app_rx)
                .await
                .is_err());
            if explicit_cancel {
                validation
                    .take()
                    .unwrap()
                    .send(Err(ReceiveError::CancelledByReceiver))
                    .unwrap();
            } else {
                drop(validation.take());
            }
        }
        let actual = tokio::time::timeout(Duration::from_secs(5), app_rx)
            .await
            .unwrap()
            .unwrap();
        let retained = tokio::fs::read(&path).await.unwrap();
        tokio::fs::remove_file(&path).await.unwrap(); // cleanup only this exact test fixture
        assert_eq!(retained, contents);
        assert_eq!(actual, Err(uncertainty()));
    }

    #[tokio::test]
    async fn durability_uncertainty_survives_dropped_internal_and_validation_receivers() {
        uncertainty_after_drop(false, false).await;
    }

    #[tokio::test]
    async fn durability_uncertainty_survives_consumed_internal_result_then_dropped_validation() {
        uncertainty_after_drop(true, false).await;
    }

    #[tokio::test]
    async fn durability_uncertainty_takes_precedence_over_a_generic_cancellation() {
        uncertainty_after_drop(true, true).await;
    }

    #[tokio::test]
    async fn complete_writer_does_not_grant_publication_without_handler_validation() {
        let (app_tx, app_rx) = oneshot::channel();
        let (binary, internal, validation) = spawn_writer_task(
            |mut rx| async move {
                while rx.recv().await.is_some() {}
                Ok(())
            },
            app_tx,
        );
        binary.send(Bytes::from_static(b"complete")).await.unwrap();
        drop(binary);
        assert_eq!(internal.await.unwrap(), Ok(()));
        drop(validation);
        assert_eq!(app_rx.await.unwrap(), Err(ReceiveError::Aborted));
    }
    /// Inject an actual partial-write or flush I/O failure around a real
    /// temporary file without altering permissions, exhausting storage, or
    /// touching any user file.
    struct FaultingFile {
        file: tokio::fs::File,
        fail_after: Option<usize>,
        flush_failure: bool,
        attempted: usize,
    }

    impl tokio::io::AsyncWrite for FaultingFile {
        fn poll_write(
            self: std::pin::Pin<&mut Self>,
            cx: &mut std::task::Context<'_>,
            buf: &[u8],
        ) -> std::task::Poll<std::io::Result<usize>> {
            use std::task::Poll;
            let this = self.get_mut();
            let allowed = this.fail_after.map_or(buf.len(), |limit| {
                limit.saturating_sub(this.attempted).min(buf.len())
            });
            if allowed == 0 && !buf.is_empty() {
                return Poll::Ready(Err(std::io::Error::other("injected write failure")));
            }
            let result = std::pin::Pin::new(&mut this.file).poll_write(cx, &buf[..allowed]);
            if let Poll::Ready(Ok(size)) = result {
                this.attempted += size;
            }
            result
        }

        fn poll_flush(
            self: std::pin::Pin<&mut Self>,
            cx: &mut std::task::Context<'_>,
        ) -> std::task::Poll<std::io::Result<()>> {
            use std::task::Poll;
            let this = self.get_mut();
            let result = std::pin::Pin::new(&mut this.file).poll_flush(cx);
            if result.is_ready() && this.flush_failure {
                return Poll::Ready(Err(std::io::Error::other("injected flush failure")));
            }
            result
        }

        fn poll_shutdown(
            self: std::pin::Pin<&mut Self>,
            cx: &mut std::task::Context<'_>,
        ) -> std::task::Poll<std::io::Result<()>> {
            std::pin::Pin::new(&mut self.get_mut().file).poll_shutdown(cx)
        }
    }

    async fn actual_chunk_fault(
        bytes: &'static [u8],
        fail_after: Option<usize>,
        flush_failure: bool,
        durable: bool,
    ) -> (ReceiveError, Vec<u8>) {
        let path = std::env::temp_dir().join(format!("kaze-chunk-fault-{}", uuid::Uuid::new_v4()));
        let mut writer = FaultingFile {
            file: tokio::fs::File::create(&path).await.unwrap(),
            fail_after,
            flush_failure,
            attempted: 0,
        };
        let (tx, mut rx) = mpsc::channel(1);
        tx.send(Bytes::from_static(bytes)).await.unwrap();
        drop(tx);
        let result = receive_file_chunks(&mut writer, 4, &mut rx, None, durable).await;
        // Drain and release the actual file before reading/cleaning fixture.
        drop(writer.file.into_std().await);
        let bytes = tokio::fs::read(&path).await.unwrap();
        tokio::fs::remove_file(&path).await.unwrap();
        (result.unwrap_err(), bytes)
    }

    #[tokio::test]
    async fn full_received_body_flush_failure_is_durability_uncertain() {
        let (error, bytes) = actual_chunk_fault(b"abcd", None, true, true).await;
        assert_eq!(bytes, b"abcd");
        assert!(
            matches!(error, ReceiveError::DurabilityUncertain(_)),
            "{error}"
        );
    }

    #[tokio::test]
    async fn partial_failure_writing_last_chunk_is_durability_uncertain() {
        let (error, bytes) = actual_chunk_fault(b"abcd", Some(2), false, true).await;
        assert_eq!(bytes, b"ab");
        assert!(
            matches!(error, ReceiveError::DurabilityUncertain(_)),
            "{error}"
        );
    }

    #[tokio::test]
    async fn failure_provably_before_final_bytes_remains_incomplete() {
        let (error, bytes) = actual_chunk_fault(b"ab", Some(1), false, true).await;
        assert_eq!(bytes, b"a");
        assert!(matches!(error, ReceiveError::Failed(_)), "{error}");
    }
    #[tokio::test]
    async fn non_durable_target_keeps_its_existing_failure_classification() {
        let (error, bytes) = actual_chunk_fault(b"abcd", None, true, false).await;
        assert_eq!(bytes, b"abcd");
        assert!(matches!(error, ReceiveError::Failed(_)), "{error}");
    }
    /// Dropping the HTTP task must not tell the application to delete or
    /// reopen a destination whose writer has not even opened it yet.
    #[tokio::test]
    async fn handler_drop_reports_failure_only_after_writer_releases_target() {
        let path = std::env::temp_dir().join(format!("kaze-writer-{}", uuid::Uuid::new_v4()));
        let writer_path = path.clone();
        let (opening_tx, opening_rx) = oneshot::channel::<()>();
        let (gate_tx, gate_rx) = oneshot::channel::<()>();
        let (app_tx, mut app_rx) = oneshot::channel::<ReceiveResult>();
        static WORK: tokio::sync::Semaphore = tokio::sync::Semaphore::const_new(1);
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
            Arc::new(WORK.try_acquire().unwrap()),
        );
        opening_rx.await.unwrap();
        assert_eq!(WORK.available_permits(), 0);
        // Equivalent to the service future being dropped by Hyper.
        drop(binary);
        drop(writer_result);
        drop(validation);
        assert!(tokio::time::timeout(Duration::from_millis(50), &mut app_rx)
            .await
            .is_err());
        assert!(WORK.try_acquire().is_err());
        gate_tx.send(()).unwrap();
        let outcome = tokio::time::timeout(Duration::from_secs(5), app_rx)
            .await
            .unwrap()
            .unwrap();
        assert_eq!(outcome, Err(ReceiveError::Aborted));
        assert_eq!(WORK.available_permits(), 1);
        // Once signalled, the target can be cleaned without a late writer
        // reopening it. The gate prevents timing-dependent false passes.
        tokio::fs::remove_file(&path).await.unwrap();
        assert!(!path.exists());
    }
}

#[cfg(test)]
pub(crate) fn test_validated_save(
    outcome_tx: oneshot::Sender<ReceiveResult>,
    publication_rx: oneshot::Receiver<Result<(), String>>,
) -> ValidatedSave {
    ValidatedSave {
        result: SaveResult::Success,
        outcome_tx: Some(outcome_tx),
        publication_rx: Some(publication_rx),
        error: None,
    }
}
