//! The receiving side: incoming transfer requests, the Y/N/P decision and the
//! active receive session.

use super::App;
#[cfg(test)]
use super::sending::MAX_MESSAGE_BYTES;
use crate::sanitize;
use crate::ui::Category;
use crate::util::{self, SpeedMeter};
use localsend::http::client::v2::LsHttpClientV2;
use localsend::http::server::ServerHandle;
use localsend::http::server::common::save::{
    FileUploadTarget, ReceiveError, ReceiveResult, writer_outcome,
};
use localsend::http::server::v2::{
    ActiveSessionLifecycle, ActiveSessionOutcome, PrepareLifecycle, PrepareOutcome,
    PrepareUploadDecisionV2, ServerEventV2, SessionEndReasonV2,
};
use localsend::model::discovery::ProtocolType;
use localsend::model::transfer::{FileDto, complete_inline_message as message_of};
use std::collections::{HashMap, HashSet};
use std::sync::Arc;
use std::sync::atomic::{AtomicU64, Ordering};
use std::time::{Duration, Instant};
use tokio::sync::{mpsc, oneshot};

/// Where to reach the device a receive session originates from, so a
/// receiver-side cancel can be delivered back to it over HTTP.
#[derive(Clone)]
pub(super) struct SenderTarget {
    pub(super) host: String,
    pub(super) port: u16,
    pub(super) protocol: ProtocolType,
    pub(super) fingerprint: String,
}

/// An incoming transfer request waiting for the user's Y/N/P decision.
pub(super) struct PendingReceive {
    pub(super) session_id: String,
    pub(super) alias: String,
    pub(super) sender: SenderTarget,
    /// Whether `sender.fingerprint` is proven by a client certificate.
    /// Only verified senders can be paired.
    pub(super) verified: bool,
    pub(super) files: HashMap<String, FileDto>,
    pub(super) decision_tx: oneshot::Sender<PrepareUploadDecisionV2>,
}

/// One observed CLI decision. Keep the exact lifecycle until native commits,
/// even after consuming the answer sender; an enqueued answer is not proof
/// that the native pending slot accepted it.
pub(super) struct PrepareObservation {
    session_id: String,
    alias: String,
    lifecycle: Arc<PrepareLifecycle>,
    presented: bool,
    local_cancel_reported: bool,
    intent: Option<DecisionIntent>,
}

#[derive(Debug, PartialEq, Eq)]
enum DecisionIntent {
    Accept { pair_fingerprint: Option<String> },
    Decline,
    InlineMessage(String),
}

struct SubmittedPendingAnswer {
    session_id: String,
    alias: String,
    sender: SenderTarget,
    files: HashMap<String, FileDto>,
    intent: DecisionIntent,
}

/// No UI or pairing side effects can run before a live responder takes the
/// user's exact decision. Even that success is only provisional until the
/// lifecycle confirms it.
fn submit_pending_answer(
    pending: PendingReceive,
    answer: Answer,
) -> Option<SubmittedPendingAnswer> {
    if pending.decision_tx.is_closed() {
        return None;
    }
    let (decision, intent) = match answer {
        Answer::Decline => (PrepareUploadDecisionV2::Decline, DecisionIntent::Decline),
        Answer::Accept | Answer::AcceptAndPair => {
            let pair_fingerprint = (matches!(answer, Answer::AcceptAndPair) && pending.verified)
                .then(|| pending.sender.fingerprint.clone());
            (
                PrepareUploadDecisionV2::Accept(pending.files.keys().cloned().collect()),
                DecisionIntent::Accept { pair_fingerprint },
            )
        }
    };
    pending.decision_tx.send(decision).ok()?;
    Some(SubmittedPendingAnswer {
        session_id: pending.session_id,
        alias: pending.alias,
        sender: pending.sender,
        files: pending.files,
        intent,
    })
}

fn confirm_decision_intent(
    outcome: PrepareOutcome,
    intent: Option<DecisionIntent>,
) -> Option<DecisionIntent> {
    match (outcome, intent) {
        (
            PrepareOutcome::Accepted,
            Some(intent @ (DecisionIntent::Accept { .. } | DecisionIntent::InlineMessage(_))),
        ) => Some(intent),
        (PrepareOutcome::Declined, Some(DecisionIntent::Decline)) => Some(DecisionIntent::Decline),
        _ => None,
    }
}

/// Semantic outcome of a native terminal event. A pending human decision
/// may expire before any upload session exists; it is not a sender abort.
enum ReceiveSessionEndEffect {
    PendingExpired(String),
    ActiveEnded,
    Ignored,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum ReceiveEnd {
    Native(SessionEndReasonV2),
    CancelledLocally,
}

fn apply_receive_session_end(
    pending: &mut Option<PendingReceive>,
    active: &mut Option<ReceiveSession>,
    session_id: &str,
    reason: SessionEndReasonV2,
) -> ReceiveSessionEndEffect {
    if matches!(reason, SessionEndReasonV2::Expired)
        && let Some(expired) = pending.take_if(|request| request.session_id == session_id)
    {
        return ReceiveSessionEndEffect::PendingExpired(expired.alias);
    }
    if let Some(session) = active
        .as_mut()
        .filter(|session| session.session_id == session_id)
    {
        session.ended = Some(ReceiveEnd::Native(reason));
        ReceiveSessionEndEffect::ActiveEnded
    } else {
        ReceiveSessionEndEffect::Ignored
    }
}

/// Exact UI reconciliation for a shown pending decision's terminal authority.
#[derive(Debug, PartialEq, Eq)]
enum PrepareTerminalEffect {
    Log {
        alias: String,
        outcome: PrepareOutcome,
    },
    ActiveEnded,
}

fn reconcile_prepare_terminal(
    observation: &PrepareObservation,
    outcome: PrepareOutcome,
    pending: &mut Option<PendingReceive>,
    active: &mut Option<ReceiveSession>,
) -> Option<PrepareTerminalEffect> {
    if !observation.presented {
        return None;
    }
    let mut effect = None;
    observation.lifecycle.deliver_terminal_once(|| {
        // Aborted says the prepare did not commit, not who won a concurrent
        // cancel. The exact local report already accounts for it. Consume
        // the terminal once without a second, misleading sender abort.
        if outcome == PrepareOutcome::Aborted && observation.local_cancel_reported {
            return true;
        }
        let reason = if outcome == PrepareOutcome::Expired {
            SessionEndReasonV2::Expired
        } else {
            SessionEndReasonV2::Cancelled
        };
        if outcome == PrepareOutcome::Aborted {
            if let Some(request) =
                pending.take_if(|request| request.session_id == observation.session_id)
            {
                effect = Some(PrepareTerminalEffect::Log {
                    alias: request.alias,
                    outcome,
                });
                return true;
            }
        }
        effect = Some(
            match apply_receive_session_end(pending, active, &observation.session_id, reason) {
                ReceiveSessionEndEffect::PendingExpired(alias) => {
                    PrepareTerminalEffect::Log { alias, outcome }
                }
                ReceiveSessionEndEffect::ActiveEnded => PrepareTerminalEffect::ActiveEnded,
                ReceiveSessionEndEffect::Ignored => {
                    // A stale UI reply may already have taken its pending value.
                    // Its exact shown observation still receives the terminal.
                    PrepareTerminalEffect::Log {
                        alias: observation.alias.clone(),
                        outcome,
                    }
                }
            },
        );
        true
    });
    effect
}

struct ReceiveFileAttempt {
    attempt_id: String,
    progress: Arc<AtomicU64>,
    outcome: Option<bool>,
}

/// An accepted upload session that is being received.
pub(super) struct ReceiveSession {
    pub(super) session_id: String,
    lifecycle: Option<Arc<ActiveSessionLifecycle>>,
    pub(super) alias: String,
    pub(super) sender: SenderTarget,
    pub(super) files: HashMap<String, FileDto>,
    pub(super) total_bytes: u64,
    pub(super) finished_files: usize,
    pub(super) failed_files: usize,
    pub(super) finalized_bytes: u64,
    attempts: HashMap<String, ReceiveFileAttempt>,
    pub(super) started: Instant,
    pub(super) speed: SpeedMeter,

    /// Local and remote cancellations both wait for every started writer.
    ended: Option<ReceiveEnd>,
}

impl ReceiveSession {
    fn new(
        session_id: String,
        alias: String,
        sender: SenderTarget,
        files: HashMap<String, FileDto>,
    ) -> Self {
        let total_bytes = files.values().map(|file| file.size).sum();
        Self {
            session_id,
            lifecycle: None,
            alias,
            sender,
            files,
            total_bytes,
            finished_files: 0,
            failed_files: 0,
            finalized_bytes: 0,
            attempts: HashMap::new(),
            started: Instant::now(),
            speed: SpeedMeter::new(),
            ended: None,
        }
    }

    fn observe_accepted(&mut self, observation: &PrepareObservation) {
        if self.session_id == observation.session_id
            && observation.lifecycle.outcome() == PrepareOutcome::Accepted
            && self.lifecycle.is_none()
        {
            self.lifecycle = observation.lifecycle.active_session();
        }
    }

    /// Observe only the exact ordinary session's native terminal authority.
    /// The queue copy is optional and must not apply a second terminal.
    fn reconcile_terminal(&mut self) -> bool {
        let Some(lifecycle) = self.lifecycle.clone() else {
            return false;
        };
        let ActiveSessionOutcome::Ended(reason) = lifecycle.outcome() else {
            return false;
        };
        let mut applied = false;
        lifecycle.deliver_terminal_once(|| {
            self.ended = Some(ReceiveEnd::Native(reason));
            applied = true;
            true
        });
        applied
    }

    /// A token can create another native attempt after checksum failure.
    /// Retain only the latest exact attempt for each accepted file, without
    /// treating duplicate notifications as additional files or successes.
    fn begin_file_attempt(
        &mut self,
        file_id: &str,
        attempt_id: &str,
        progress: Arc<AtomicU64>,
    ) -> bool {
        if !self.files.contains_key(file_id) {
            return false;
        }
        if let Some(previous) = self.attempts.get(file_id) {
            if previous.attempt_id == attempt_id || previous.outcome == Some(true) {
                return false;
            }
            if previous.outcome == Some(false) {
                self.failed_files -= 1;
            }
        }
        self.attempts.insert(
            file_id.to_string(),
            ReceiveFileAttempt {
                attempt_id: attempt_id.to_string(),
                progress,
                outcome: None,
            },
        );
        true
    }

    fn account_file_result(&mut self, file_id: &str, attempt_id: &str, success: bool) -> bool {
        let Some(file) = self.files.get(file_id) else {
            return false;
        };
        let Some(attempt) = self.attempts.get_mut(file_id) else {
            return false;
        };
        if attempt.attempt_id != attempt_id || attempt.outcome.is_some() {
            return false;
        }
        attempt.outcome = Some(success);
        if success {
            self.finished_files += 1;
            self.finalized_bytes += file.size;
        } else {
            self.failed_files += 1;
        }
        true
    }

    fn has_unsettled_attempts(&self) -> bool {
        self.attempts
            .values()
            .any(|attempt| attempt.outcome.is_none())
    }

    fn summary(&self) -> String {
        let reason = match self.ended.expect("settled receive") {
            ReceiveEnd::Native(SessionEndReasonV2::Finished) => return self.finished_summary(),
            ReceiveEnd::Native(SessionEndReasonV2::Expired) => "Upload session expired",
            ReceiveEnd::Native(SessionEndReasonV2::Cancelled) => "Cancelled by sender",
            ReceiveEnd::CancelledLocally => "You cancelled",
        };
        format!(
            "{}: {reason} ({} of {} files received)",
            self.alias,
            self.finished_files,
            self.files.len()
        )
    }

    fn finished_summary(&self) -> String {
        let mut text = format!(
            "{}: Received {} file{} ({}, took {})",
            self.alias,
            self.finished_files,
            if self.finished_files == 1 { "" } else { "s" },
            util::format_bytes(self.finalized_bytes),
            util::format_duration(self.started.elapsed()),
        );
        // If target event delivery failed before any writer existed, there
        // is no ReceiveFileResult. A Finished native slot does not prove
        // that every accepted file arrived: count missing exact IDs failed.
        let missing = self
            .files
            .keys()
            .filter(|id| {
                self.attempts
                    .get(*id)
                    .is_none_or(|attempt| attempt.outcome.is_none())
            })
            .count();
        let failed = self.failed_files + missing;
        if failed > 0 {
            text.push_str(&format!(", {failed} failed"));
        }
        text
    }

    pub(super) fn done_bytes(&self) -> u64 {
        self.finalized_bytes
            + self
                .attempts
                .values()
                .filter(|attempt| attempt.outcome.is_none())
                .map(|attempt| attempt.progress.load(Ordering::Relaxed))
                .sum::<u64>()
    }
}

// The HTTP slot can reopen before a writer's result reaches the CLI event queue.
// Keep these summaries out of the active request and bound their retained offers.
const MAX_SETTLING_RECEIVES: usize = 4;

#[derive(Default)]
pub(super) struct Receives {
    pub(super) active: Option<ReceiveSession>,
    settling: Vec<ReceiveSession>,
}

impl Receives {
    fn can_start(&self) -> bool {
        self.active.is_none() && self.settling.len() < MAX_SETTLING_RECEIVES
    }

    /// Only the native slot can decide whether local cancellation won. A
    /// finished or remotely cancelled session keeps its authoritative result.
    async fn cancel_active(
        &mut self,
        server: &ServerHandle,
        observation: &mut Option<PrepareObservation>,
    ) -> Result<Option<(String, SenderTarget)>, tokio::time::error::Elapsed> {
        let Some(session) = self.active.as_mut().filter(|s| s.ended.is_none()) else {
            return Ok(None);
        };
        let cancelled = tokio::time::timeout(
            Duration::from_secs(1),
            server.cancel_v2_session(&session.session_id),
        )
        .await?;
        if !cancelled {
            return Ok(None);
        }
        if let Some(request) = observation.as_mut().filter(|request| {
            request.session_id == session.session_id
                && request.lifecycle.outcome() != PrepareOutcome::Accepted
        }) {
            request.local_cancel_reported = true;
        }
        session.ended = Some(ReceiveEnd::CancelledLocally);
        Ok(Some((session.session_id.clone(), session.sender.clone())))
    }

    fn account(
        &mut self,
        session_id: &str,
        file_id: &str,
        attempt_id: &str,
        success: bool,
    ) -> Option<&ReceiveSession> {
        for session in self.active.iter_mut().chain(self.settling.iter_mut()) {
            if session.session_id == session_id
                && session.account_file_result(file_id, attempt_id, success)
            {
                return Some(session);
            }
        }
        None
    }

    fn take_finished(&mut self) -> Option<ReceiveSession> {
        if let Some(session) = self.active.take_if(|session| session.ended.is_some()) {
            if !session.has_unsettled_attempts() {
                return Some(session);
            }
            self.settling.push(session);
        }
        let index = self
            .settling
            .iter()
            .position(|session| !session.has_unsettled_attempts())?;
        Some(self.settling.swap_remove(index))
    }
}

/// Maximum number of files listed in an incoming request prompt.
const MAX_LISTED_FILES: usize = 20;

/// The user's decision on a [`PendingReceive`].
#[derive(Debug, PartialEq)]
pub(super) enum Answer {
    Accept,
    Decline,
    AcceptAndPair,
}

/// Keep the original reservation through writer release and validation.
async fn receive_into(
    reservation: util::ReservedFile,
    progress: Arc<AtomicU64>,
    target_tx: oneshot::Sender<FileUploadTarget>,
) -> ReceiveResult {
    let (progress_tx, mut progress_rx) = mpsc::channel::<u64>(16);
    let (result_tx, result_rx) = oneshot::channel::<ReceiveResult>();
    let file = match reservation.writer() {
        Ok(file) => file,
        Err(e) => {
            let _ = reservation.discard();
            return Err(ReceiveError::Failed(format!(
                "Could not open the receive target: {e}"
            )));
        }
    };
    let target = FileUploadTarget::Open {
        file,
        result_tx,
        progress_tx: Some(progress_tx),
        publication_rx: None,
    };

    let result = if target_tx.send(target).is_err() {
        Err(ReceiveError::Aborted)
    } else {
        // Wait for the writer to release its handle even when the result is lost.
        let (result, ()) = tokio::join!(writer_outcome(result_rx), async {
            while let Some(written) = progress_rx.recv().await {
                progress.store(written, Ordering::Relaxed);
            }
        });
        result
    };

    match result {
        Ok(()) => Ok(()),
        Err(ReceiveError::DurabilityUncertain(reason)) => Err(ReceiveError::DurabilityUncertain(
            format!("{reason} (retained {})", reservation.path.display()),
        )),
        Err(reason) => {
            if let Err(error) = reservation.discard() {
                return Err(ReceiveError::Failed(format!(
                    "{reason} (incomplete file retained: {error})"
                )));
            }
            Err(reason)
        }
    }
}

impl App {
    fn reconcile_active_observation(&mut self) {
        if self
            .receive
            .active
            .as_mut()
            .is_some_and(ReceiveSession::reconcile_terminal)
        {
            self.finish_receive_if_done();
        }
    }

    pub(super) fn reconcile_prepare_observation(&mut self) {
        // Reconcile A before any queued B becomes visible, including ticks
        // when the native terminal event could not enter a full queue.
        self.reconcile_active_observation();
        let Some(outcome) = self
            .observed_prepare
            .as_ref()
            .map(|request| request.lifecycle.outcome())
        else {
            return;
        };
        if outcome == PrepareOutcome::AwaitingDecision {
            return;
        }
        let observation = self.observed_prepare.take().unwrap();
        if matches!(outcome, PrepareOutcome::Accepted | PrepareOutcome::Declined) {
            if let Some(session) = self.receive.active.as_mut() {
                session.observe_accepted(&observation);
            }
            match confirm_decision_intent(outcome, observation.intent) {
                Some(DecisionIntent::Decline) => self.ui.log(
                    Category::Receive,
                    &format!("{}: You declined", observation.alias),
                ),
                Some(DecisionIntent::InlineMessage(message)) => self.ui.log(
                    Category::Receive,
                    &format!("{}: Message received\n{}", observation.alias, message),
                ),
                Some(DecisionIntent::Accept { pair_fingerprint }) => {
                    self.ui.log(
                        Category::Receive,
                        &format!("{}: You accepted", observation.alias),
                    );
                    if let Some(fingerprint) = pair_fingerprint {
                        let channels = self
                            .discovery
                            .device_by_fingerprint(&fingerprint)
                            .map(|stored| crate::storage::PairedChannel::channels_of(&stored))
                            .unwrap_or_default();
                        match self.storage.paired.insert(
                            fingerprint,
                            observation.alias.clone(),
                            channels,
                        ) {
                            Ok(()) => self.ui.log(
                                Category::Receive,
                                &format!(
                                    "{}: Paired. Future requests are auto-accepted.",
                                    observation.alias
                                ),
                            ),
                            Err(err) => self.ui.log(
                                Category::Receive,
                                &format!(
                                    "{}: Paired for this run, but saving failed: {err:#}",
                                    observation.alias
                                ),
                            ),
                        }
                    }
                }
                None => {}
            }
            self.reconcile_active_observation();
            return;
        }

        match reconcile_prepare_terminal(
            &observation,
            outcome,
            &mut self.pending,
            &mut self.receive.active,
        ) {
            Some(PrepareTerminalEffect::Log { alias, outcome }) => self.ui.log(
                Category::Receive,
                &format!(
                    "{}: {}",
                    alias,
                    if outcome == PrepareOutcome::Expired {
                        "Receive request expired while waiting for a decision"
                    } else {
                        "Aborted by sender"
                    }
                ),
            ),
            Some(PrepareTerminalEffect::ActiveEnded) => self.finish_receive_if_done(),
            None => {}
        }
    }

    pub(super) fn handle_server_event(&mut self, event: ServerEventV2) {
        self.reconcile_prepare_observation();
        match event {
            ServerEventV2::Register { ip, info } => {
                self.device_confirmed(ip.to_string(), info);
            }
            ServerEventV2::PrepareUpload {
                session_id,
                ip,
                info,
                sender_fingerprint,
                files,
                decision_tx,
                lifecycle,
            } => {
                // Queued by a server that has since been stopped (e.g. a web
                // mode toggle): the sender is gone, and `verified` below would
                // be judged against the new mode.
                if decision_tx.is_closed()
                    || lifecycle.outcome() != PrepareOutcome::AwaitingDecision
                    || self.observed_prepare.is_some()
                {
                    return;
                }

                if !self.receive.can_start() && message_of(&files).is_none() {
                    let _ = decision_tx.send(PrepareUploadDecisionV2::Decline);
                    self.ui.log(
                        Category::Receive,
                        "Waiting for earlier files to finish. Try again shortly.",
                    );
                    return;
                }

                // Pairing requires a verified client certificate outside a web session.
                let verified = self.web.is_none() && sender_fingerprint.is_some();

                // The sender is clearly reachable; make sure it has a slot.
                // Only a proven `info` may enter the store: a claim could
                // rename a known device or attach a channel to it.
                if verified {
                    self.device_confirmed(ip.to_string(), info.clone());
                }

                if decision_tx.is_closed()
                    || lifecycle.outcome() != PrepareOutcome::AwaitingDecision
                {
                    return;
                }
                let alias = sanitize::single_line(&info.alias);
                self.observed_prepare = Some(PrepareObservation {
                    session_id: session_id.clone(),
                    alias: alias.clone(),
                    lifecycle,
                    presented: false,
                    local_cancel_reported: false,
                    intent: None,
                });
                if let Some(message) = message_of(&files) {
                    // Display an inline receipt only when native confirms
                    // the submitted decision, not on a stale closed sender.
                    if decision_tx
                        .send(PrepareUploadDecisionV2::Accept(HashSet::new()))
                        .is_ok()
                    {
                        self.observed_prepare.as_mut().unwrap().intent =
                            Some(DecisionIntent::InlineMessage(sanitize::multi_line(message)));
                    }
                    self.reconcile_prepare_observation();
                    return;
                }

                let sender = SenderTarget {
                    host: ip.to_string(),
                    port: info.port,
                    protocol: info.protocol,
                    fingerprint: sender_fingerprint.unwrap_or_else(|| info.fingerprint.clone()),
                };

                if verified && self.storage.paired.contains(&sender.fingerprint) {
                    let ids: HashSet<String> = files.keys().cloned().collect();
                    if decision_tx
                        .send(PrepareUploadDecisionV2::Accept(ids))
                        .is_ok()
                    {
                        // Nothing to confirm: the progress bar and the summary
                        // are the whole story for an auto-accepted request.
                        self.receive.active =
                            Some(ReceiveSession::new(session_id, alias, sender, files));
                        self.observed_prepare.as_mut().unwrap().presented = true;
                    }
                } else {
                    let total: u64 = files.values().map(|file| file.size).sum();
                    let mut lines = vec![
                        alias.clone(),
                        format!("\nFiles ({}, {}):", files.len(), util::format_bytes(total)),
                    ];
                    let mut sorted: Vec<&FileDto> = files.values().collect();
                    sorted.sort_by_key(|file| std::cmp::Reverse(file.size));
                    for file in sorted.iter().take(MAX_LISTED_FILES) {
                        lines.push(format!(
                            "  {} ({})",
                            sanitize::single_line(&file.file_name),
                            util::format_bytes(file.size)
                        ));
                    }
                    if sorted.len() > MAX_LISTED_FILES {
                        lines.push(format!(
                            "  ... and {} more",
                            sorted.len() - MAX_LISTED_FILES
                        ));
                    }
                    // Unverified senders have no stable identity worth pairing:
                    // the fingerprint is a self-reported payload value.
                    let prompt = match verified {
                        false => "\nAccept? Y/N",
                        true => "\nAccept? Y/N/P (P = accept and pair)",
                    };
                    lines.push(prompt.to_string());
                    self.ui.log(Category::Receive, &lines.join("\n"));
                    self.pending = Some(PendingReceive {
                        session_id,
                        alias,
                        sender,
                        verified,
                        files,
                        decision_tx,
                    });
                    self.observed_prepare.as_mut().unwrap().presented = true;
                }
                self.reconcile_prepare_observation();
            }
            ServerEventV2::FileUpload {
                session_id,
                file_id,
                attempt_id,
                file,
                target_tx,
            } => self.handle_file_upload(session_id, file_id, attempt_id, file, target_tx),
            ServerEventV2::SessionEnd { .. } => {
                // Both pending and active terminal queue copies are optional.
                // Reconcile the exact observed lifecycle, not a stale event
                // ID; settlement might race the first read above.
                self.reconcile_prepare_observation();
            }
            ServerEventV2::PrepareUploadAborted { .. } => {
                // The same exact authoritative pending outcome was observed
                // before dispatch; this queue copy has no independent effect.
            }
            ServerEventV2::CancelReceived { ip, session_id } => {
                if let Some(send) = &self.send
                    && send.session_id.as_deref() == Some(session_id.as_str())
                    && send.host == ip.to_string()
                {
                    send.cancel.by_peer.store(true, Ordering::Relaxed);
                    send.cancel.token.cancel();
                }
            }
            ServerEventV2::ListenerFailed { error } => {
                self.ui.log(
                    Category::Receive,
                    &format!("Server stopped, no longer receiving: {error}"),
                );
            }
        }
    }

    fn handle_file_upload(
        &mut self,
        session_id: String,
        file_id: String,
        attempt_id: String,
        file: FileDto,
        target_tx: oneshot::Sender<FileUploadTarget>,
    ) {
        let Some(session) = self.receive.active.as_mut().filter(|session| {
            session.session_id == session_id
                && session
                    .lifecycle
                    .as_ref()
                    .is_some_and(|lifecycle| lifecycle.outcome() == ActiveSessionOutcome::Receiving)
        }) else {
            // Unknown or ended session: never allocate a file target.
            return;
        };
        if target_tx.is_closed() {
            return;
        }

        let progress = Arc::new(AtomicU64::new(0));
        if !session.begin_file_attempt(&file_id, &attempt_id, progress.clone()) {
            // Unknown, repeated or already-successful ID: never allocate a
            // second target in response to that obsolete event.
            return;
        }

        let destination = &self.storage.destination;
        let reservation = match util::create_unique(destination, &file.file_name) {
            Ok(path) => path,
            Err(err) => {
                // Dropping the responder fails the request.
                let destination = destination.display();
                let result = Err(ReceiveError::Failed(format!(
                    "Failed to create a file in {destination}: {err}"
                )));
                self.receive_file_result(session_id, file_id, attempt_id, result);
                return;
            }
        };

        let events_tx = self.events_tx.clone();
        self.uploads.spawn(async move {
            let result = receive_into(reservation, progress, target_tx).await;
            let _ = events_tx
                .send(super::AppEvent::ReceiveFileResult {
                    session_id,
                    file_id,
                    attempt_id,
                    result,
                })
                .await;
        });
    }

    pub(super) fn receive_file_result(
        &mut self,
        session_id: String,
        file_id: String,
        attempt_id: String,
        result: ReceiveResult,
    ) {
        let Some(session) =
            self.receive
                .account(&session_id, &file_id, &attempt_id, result.is_ok())
        else {
            return;
        };
        if let Err(err) = result
            && err != ReceiveError::CancelledByReceiver
            && !(session.ended == Some(ReceiveEnd::CancelledLocally)
                && err == ReceiveError::Aborted)
        {
            let name = session
                .files
                .get(&file_id)
                .map(|file| sanitize::single_line(&file.file_name))
                .unwrap_or_else(|| sanitize::single_line(&file_id));
            let alias = session.alias.clone();
            self.ui.log(
                Category::Receive,
                &format!("{alias}: Failed to receive {name}: {err}"),
            );
        }
        self.finish_receive_if_done();
    }

    /// Retire an ended session immediately, but report it only after the
    /// started attempts have settled, even if a new receive has started.
    fn finish_receive_if_done(&mut self) {
        let had_active = self.receive.active.is_some();
        if let Some(session) = self.receive.take_finished() {
            self.ui.log(Category::Receive, &session.summary());
        }
        if had_active && self.receive.active.is_none() {
            self.render_status();
        }
    }

    pub(super) async fn cancel_receive(&mut self) {
        self.reconcile_prepare_observation();
        let result = self
            .receive
            .cancel_active(&self.server, &mut self.observed_prepare)
            .await;
        // Acceptance, expiry or a terminal result may have won the slot
        // between the first observation and the cancellation request.
        self.reconcile_prepare_observation();
        let (session_id, sender) = match result {
            Ok(Some(target)) => target,
            Ok(None) => return,
            Err(_) => {
                if self.receive.active.is_some() {
                    self.ui.log(
                        Category::Receive,
                        "Could not stop receiving. Press Ctrl+C to retry.",
                    );
                }
                return;
            }
        };
        if let Some(session) = &self.receive.active
            && session.has_unsettled_attempts()
        {
            self.ui
                .log(Category::Receive, &format!("{}: Cancelling", session.alias));
        }
        self.finish_receive_if_done();
        let identity = self.storage.identity.clone();
        tokio::spawn(async move {
            // Best effort: without it the sender only notices through its
            // failing upload requests.
            let expected_fingerprint = match sender.protocol {
                ProtocolType::Https => Some(sender.fingerprint.clone()),
                ProtocolType::Http => None,
            };
            let Ok(client) = LsHttpClientV2::try_new(
                &identity.key_pem,
                &identity.cert_pem,
                expected_fingerprint,
                Some(Duration::from_secs(5)),
            ) else {
                return;
            };
            let protocol = match sender.protocol {
                ProtocolType::Http => ProtocolType::Http,
                ProtocolType::Https => ProtocolType::Https,
            };
            let _ = client
                .cancel(protocol, &sender.host, sender.port, &session_id)
                .await;
        });
    }

    pub(super) fn answer_pending(&mut self, answer: Answer) {
        self.reconcile_prepare_observation();
        let Some(pending) = self.pending.take() else {
            return;
        };
        if !self.observed_prepare.as_ref().is_some_and(|observed| {
            observed.session_id == pending.session_id
                && observed.lifecycle.outcome() == PrepareOutcome::AwaitingDecision
        }) {
            return;
        }

        let Some(submitted) = submit_pending_answer(pending, answer) else {
            // The observation survives this failed send, even though its UI
            // responder is gone. Its real terminal determines the feedback.
            self.reconcile_prepare_observation();
            return;
        };
        let accepting = matches!(&submitted.intent, DecisionIntent::Accept { .. });
        if let Some(observed) = self
            .observed_prepare
            .as_mut()
            .filter(|request| request.session_id == submitted.session_id)
        {
            observed.intent = Some(submitted.intent);
        } else {
            return;
        }
        if accepting {
            // Install before native upload events can be processed. The
            // accepted log and pair authorization remain provisional until
            // the authoritative lifecycle is Accepted.
            self.receive.active = Some(ReceiveSession::new(
                submitted.session_id,
                submitted.alias,
                submitted.sender,
                submitted.files,
            ));
        }
        self.reconcile_prepare_observation();
    }
}

#[cfg(test)]
mod tests {
    use super::{
        MAX_MESSAGE_BYTES, PendingReceive, ReceiveEnd, ReceiveSession, ReceiveSessionEndEffect,
        Receives, SenderTarget, apply_receive_session_end, message_of, receive_into,
    };
    use localsend::http::server::common::save::{FileUploadTarget, ReceiveError, ReceiveResult};
    use localsend::http::server::v2::SessionEndReasonV2;
    use localsend::model::discovery::ProtocolType;
    use localsend::model::transfer::FileDto;
    use std::collections::HashMap;
    use std::path::PathBuf;
    use std::sync::Arc;
    use std::sync::atomic::AtomicU64;
    use std::time::Duration;
    use tokio::sync::{mpsc, oneshot};
    use tokio::task::JoinHandle;

    type ActualPrepareRequest = JoinHandle<
        Result<
            localsend::http::dto_v2::PrepareUploadResultV2,
            localsend::http::client::ClientError,
        >,
    >;

    struct ActualPrepareFixture {
        client: Arc<super::LsHttpClientV2>,
        fingerprint: String,
        server: localsend::http::server::ServerHandle,
        events: mpsc::Receiver<super::ServerEventV2>,
        event_tx: mpsc::Sender<super::ServerEventV2>,
        _stop: oneshot::Sender<()>,
    }

    impl ActualPrepareFixture {
        async fn start(decision_timeout: Duration) -> Self {
            use localsend::crypto::cert::generate_self_signed;
            use localsend::http::server::web::WebConfig;
            use localsend::http::server::{
                ReceivePhaseTimeouts, ServerConfigV2, TlsConfig, start_loopback,
            };
            use localsend::http::state::ClientInfo;
            let sender = generate_self_signed().unwrap();
            let receiver = generate_self_signed().unwrap();
            let client = Arc::new(
                super::LsHttpClientV2::try_new(
                    &sender.private_key_pem,
                    &sender.certificate_pem,
                    Some(receiver.fingerprint.clone()),
                    None,
                )
                .unwrap(),
            );
            let (event_tx, events) = mpsc::channel(8);
            let (stop, stop_rx) = oneshot::channel();
            let server = start_loopback(
                0,
                Some(TlsConfig {
                    cert: receiver.certificate_pem,
                    private_key: receiver.private_key_pem,
                }),
                ClientInfo {
                    alias: "synthetic CLI receiver".into(),
                    version: "2.2".into(),
                    device_model: None,
                    device_type: None,
                    token: receiver.fingerprint,
                },
                None,
                Some(ServerConfigV2 {
                    pin: None,
                    verify_checksums: true,
                    event_tx: event_tx.clone(),
                    receive_timeouts: ReceivePhaseTimeouts {
                        event_delivery: Duration::from_millis(100),
                        prepare_decision: decision_timeout,
                        ..Default::default()
                    },
                }),
                WebConfig::default(),
                stop_rx,
            )
            .await
            .unwrap();
            Self {
                client,
                fingerprint: sender.fingerprint,
                server,
                events,
                event_tx,
                _stop: stop,
            }
        }

        async fn next_event(&mut self) -> super::ServerEventV2 {
            tokio::time::timeout(Duration::from_secs(2), self.events.recv())
                .await
                .unwrap()
                .unwrap()
        }
        async fn prepare(
            &mut self,
            alias: &str,
        ) -> (
            PendingReceive,
            Arc<super::PrepareLifecycle>,
            ActualPrepareRequest,
        ) {
            self.prepare_files(alias, &["file"]).await
        }

        async fn prepare_files(
            &mut self,
            alias: &str,
            ids: &[&str],
        ) -> (
            PendingReceive,
            Arc<super::PrepareLifecycle>,
            ActualPrepareRequest,
        ) {
            use localsend::http::dto_v2::{PrepareUploadRequestDtoV2, RegisterDtoV2};
            let offer = PrepareUploadRequestDtoV2 {
                info: RegisterDtoV2 {
                    alias: alias.into(),
                    version: "2.2".into(),
                    device_model: None,
                    device_type: None,
                    fingerprint: self.fingerprint.clone(),
                    port: 1,
                    protocol: ProtocolType::Https,
                    download: false,
                },
                files: ids
                    .iter()
                    .map(|&id| {
                        let file = FileDto {
                            id: id.into(),
                            file_name: format!("{id}.bin"),
                            size: 1,
                            file_type: "application/octet-stream".into(),
                            sha256: None,
                            preview: None,
                            metadata: None,
                        };
                        (file.id.clone(), file)
                    })
                    .collect(),
            };
            let client = self.client.clone();
            let port = self.server.port();
            let request = tokio::spawn(async move {
                client
                    .prepare_upload(
                        ProtocolType::Https,
                        "127.0.0.1",
                        port,
                        None,
                        offer,
                        None,
                        tokio_util::sync::CancellationToken::new(),
                    )
                    .await
            });
            let event = self.next_event().await;
            let super::ServerEventV2::PrepareUpload {
                session_id,
                ip,
                info,
                sender_fingerprint,
                files,
                decision_tx,
                lifecycle,
            } = event
            else {
                panic!("unexpected prepare fixture event: {event:?}")
            };
            assert_eq!(
                sender_fingerprint.as_deref(),
                Some(self.fingerprint.as_str())
            );
            (
                PendingReceive {
                    session_id,
                    alias: info.alias,
                    sender: SenderTarget {
                        host: ip.to_string(),
                        port: info.port,
                        protocol: info.protocol,
                        fingerprint: sender_fingerprint.unwrap(),
                    },
                    verified: true,
                    files,
                    decision_tx,
                },
                lifecycle,
                request,
            )
        }

        async fn accept_files(
            &mut self,
            alias: &str,
            ids: &[&str],
        ) -> (ReceiveSession, HashMap<String, String>) {
            let (pending, lifecycle, request) = self.prepare_files(alias, ids).await;
            let answer = super::submit_pending_answer(pending, super::Answer::Accept).unwrap();
            let accepted = tokio::time::timeout(Duration::from_secs(2), request)
                .await
                .unwrap()
                .unwrap()
                .unwrap()
                .response
                .unwrap();
            assert_eq!(accepted.session_id, answer.session_id);
            let mut session =
                ReceiveSession::new(answer.session_id, answer.alias, answer.sender, answer.files);
            session.lifecycle = Some(lifecycle.active_session().unwrap());
            (session, accepted.files)
        }

        /// Wait for the actual HTTP success and writer release but withhold
        /// the corresponding CLI result, as if it were queued behind Ctrl+C.
        async fn upload_before_dispatch(
            &mut self,
            session: &mut ReceiveSession,
            token: String,
        ) -> (String, ReceiveResult) {
            let client = self.client.clone();
            let port = self.server.port();
            let id = session.session_id.clone();
            let upload = tokio::spawn(async move {
                client
                    .upload(
                        ProtocolType::Https,
                        "127.0.0.1",
                        port,
                        None,
                        &id,
                        "file",
                        &token,
                        localsend::reqwest::Body::from("x"),
                        tokio_util::sync::CancellationToken::new(),
                    )
                    .await
            });
            let super::ServerEventV2::FileUpload {
                session_id,
                file_id,
                attempt_id,
                target_tx,
                ..
            } = self.next_event().await
            else {
                panic!("expected a file target request")
            };
            assert_eq!(session_id, session.session_id);
            let progress = Arc::new(AtomicU64::new(0));
            assert!(session.begin_file_attempt(&file_id, &attempt_id, progress.clone()));
            let reservation = crate::util::create_unique(
                &std::env::temp_dir(),
                &format!("kaze-cli-{}", uuid::Uuid::new_v4()),
            )
            .unwrap();
            let path = reservation.path.clone();
            let writer = tokio::spawn(receive_into(reservation, progress, target_tx));
            let result = tokio::time::timeout(Duration::from_secs(2), async {
                upload.await.unwrap().unwrap();
                writer.await.unwrap()
            })
            .await
            .unwrap();
            assert_eq!(std::fs::read(&path).unwrap(), b"x");
            std::fs::remove_file(path).unwrap();
            (attempt_id, result)
        }
    }

    async fn expect_prepare_status(request: ActualPrepareRequest, expected: u16) {
        let result = tokio::time::timeout(Duration::from_secs(2), request)
            .await
            .unwrap()
            .unwrap();
        match result {
            Err(localsend::http::client::ClientError::StatusCode(error)) => {
                assert_eq!(error.status, expected)
            }
            Err(error) => panic!("expected HTTP {expected}: {error}"),
            Ok(response) => panic!("unexpected success HTTP {}", response.status_code),
        }
    }

    #[tokio::test(flavor = "current_thread")]
    async fn local_cancel_of_provisional_accept_does_not_report_sender_abort_or_touch_next_request()
    {
        use super::{
            Answer, PrepareObservation, PrepareOutcome, reconcile_prepare_terminal,
            submit_pending_answer,
        };
        let mut fixture = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let (pending, lifecycle, request) = fixture.prepare("locally cancelled A").await;
        let answer = submit_pending_answer(pending, Answer::AcceptAndPair).unwrap();
        let observation = PrepareObservation {
            session_id: answer.session_id.clone(),
            alias: answer.alias.clone(),
            lifecycle: lifecycle.clone(),
            presented: true,
            local_cancel_reported: false,
            intent: Some(answer.intent),
        };
        let active = Some(ReceiveSession::new(
            answer.session_id,
            answer.alias,
            answer.sender,
            answer.files,
        ));

        // Current-thread scheduling and the ready exact slot lock let local
        // cancellation win over the already enqueued accept without sleeping.
        assert_eq!(lifecycle.outcome(), PrepareOutcome::AwaitingDecision);
        let mut observed = Some(observation);
        let mut receives = Receives {
            active,
            ..Default::default()
        };
        let (id, _) = receives
            .cancel_active(&fixture.server, &mut observed)
            .await
            .unwrap()
            .unwrap();
        let cancelled_locally = receives.take_finished().unwrap();
        assert_eq!(id, cancelled_locally.session_id);
        assert_eq!(cancelled_locally.ended, Some(ReceiveEnd::CancelledLocally));
        assert!(receives.take_finished().is_none());
        let mut active = receives.active;
        let mut observation = observed.take().unwrap();
        assert!(observation.local_cancel_reported);
        expect_prepare_status(request, 403).await;
        let event = fixture.next_event().await;
        let super::ServerEventV2::PrepareUploadAborted {
            session_id,
            lifecycle: queued,
        } = event
        else {
            panic!("expected exact pending abort: {event:?}")
        };
        assert_eq!(session_id, cancelled_locally.session_id);
        assert!(Arc::ptr_eq(&queued, &lifecycle));
        assert_eq!(lifecycle.outcome(), PrepareOutcome::Aborted);
        assert!(
            super::confirm_decision_intent(lifecycle.outcome(), observation.intent.take())
                .is_none()
        );

        // Queue/callback ordering can leave A's exact terminal to reconcile
        // while B is already live. Neither B's responder nor its UI may change.
        let (next, next_lifecycle, next_request) = fixture.prepare("pending B").await;
        let next_id = next.session_id.clone();
        let mut pending = Some(next);
        let feedback = reconcile_prepare_terminal(
            &observation,
            lifecycle.outcome(),
            &mut pending,
            &mut active,
        );
        assert_eq!(pending.as_ref().unwrap().session_id, next_id);
        assert_eq!(next_lifecycle.outcome(), PrepareOutcome::AwaitingDecision);
        assert!(active.is_none());
        assert!(
            reconcile_prepare_terminal(&observation, queued.outcome(), &mut pending, &mut active)
                .is_none()
        );
        pending
            .take()
            .unwrap()
            .decision_tx
            .send(super::PrepareUploadDecisionV2::Decline)
            .unwrap();
        expect_prepare_status(next_request, 403).await;
        assert_eq!(next_lifecycle.outcome(), PrepareOutcome::Declined);
        assert_eq!(
            feedback, None,
            "already shown local cancellation must not be reported as sender abort"
        );
    }

    #[tokio::test(flavor = "current_thread")]
    async fn remote_prepare_abort_remains_visible_after_cancelling_an_unrelated_active_receive() {
        use super::{
            PrepareObservation, PrepareOutcome, PrepareTerminalEffect, reconcile_prepare_terminal,
        };
        let mut fixture = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let (pending, lifecycle, request) = fixture.prepare("remote A").await;
        let session_id = pending.session_id.clone();
        let mut observation = Some(PrepareObservation {
            session_id: session_id.clone(),
            alias: pending.alias.clone(),
            lifecycle: lifecycle.clone(),
            presented: true,
            local_cancel_reported: false,
            intent: None,
        });

        // A separate old receive is being retired; it cannot mark A as
        // locally cancelled merely because A is currently being observed.
        let mut old = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let (session, _) = old.accept_files("old", &["file"]).await;
        let mut receives = Receives {
            active: Some(session),
            ..Default::default()
        };
        assert!(
            receives
                .cancel_active(&old.server, &mut observation)
                .await
                .unwrap()
                .is_some()
        );
        assert_eq!(
            receives.take_finished().unwrap().ended,
            Some(ReceiveEnd::CancelledLocally)
        );
        let mut active = receives.active;
        let observation = observation.unwrap();
        assert!(!observation.local_cancel_reported);
        fixture
            .client
            .cancel(
                ProtocolType::Https,
                "127.0.0.1",
                fixture.server.port(),
                &session_id,
            )
            .await
            .unwrap();
        expect_prepare_status(request, 403).await;
        let event = fixture.next_event().await;
        assert!(
            matches!(event, super::ServerEventV2::PrepareUploadAborted { session_id: id, .. } if id == session_id)
        );
        assert_eq!(lifecycle.outcome(), PrepareOutcome::Aborted);
        let mut pending = Some(pending);
        assert_eq!(
            reconcile_prepare_terminal(
                &observation,
                lifecycle.outcome(),
                &mut pending,
                &mut active
            ),
            Some(PrepareTerminalEffect::Log {
                alias: "remote A".into(),
                outcome: PrepareOutcome::Aborted
            }),
        );
        assert!(pending.is_none());
        assert!(
            reconcile_prepare_terminal(
                &observation,
                lifecycle.outcome(),
                &mut pending,
                &mut active
            )
            .is_none()
        );
    }

    #[tokio::test(flavor = "current_thread")]
    async fn native_expiry_wins_before_local_cancellation() {
        use super::{
            PrepareObservation, PrepareOutcome, PrepareTerminalEffect, reconcile_prepare_terminal,
        };
        let mut fixture = ActualPrepareFixture::start(Duration::from_millis(120)).await;
        let (pending, lifecycle, request) = fixture.prepare("expiring A").await;
        // Hold the decision until the native slot expires, before the CLI
        // has processed its terminal notification.
        let active = Some(ReceiveSession::new(
            pending.session_id.clone(),
            pending.alias.clone(),
            pending.sender.clone(),
            pending.files.clone(),
        ));
        let mut observation = Some(PrepareObservation {
            session_id: pending.session_id.clone(),
            alias: pending.alias.clone(),
            lifecycle: lifecycle.clone(),
            presented: true,
            local_cancel_reported: false,
            intent: None,
        });
        expect_prepare_status(request, 408).await;
        let mut receives = Receives {
            active,
            ..Default::default()
        };
        assert!(
            receives
                .cancel_active(&fixture.server, &mut observation)
                .await
                .unwrap()
                .is_none()
        );
        let mut active = receives.active;
        let observation = observation.unwrap();
        assert!(!observation.local_cancel_reported);
        let event = fixture.next_event().await;
        assert!(
            matches!(event, super::ServerEventV2::SessionEnd { reason: SessionEndReasonV2::Expired, session_id, .. } if session_id == pending.session_id)
        );
        let mut pending = Some(pending);
        assert_eq!(lifecycle.outcome(), PrepareOutcome::Expired);
        assert_eq!(
            reconcile_prepare_terminal(
                &observation,
                lifecycle.outcome(),
                &mut pending,
                &mut active
            ),
            Some(PrepareTerminalEffect::Log {
                alias: "expiring A".into(),
                outcome: PrepareOutcome::Expired
            }),
        );
        assert!(pending.is_none());
    }

    #[tokio::test(flavor = "current_thread")]
    async fn settled_accept_is_reconciled_before_local_cancel_and_retains_verified_pair_intent() {
        use super::{
            Answer, DecisionIntent, PrepareObservation, PrepareOutcome, confirm_decision_intent,
            submit_pending_answer,
        };
        let mut fixture = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let (pending, lifecycle, request) = fixture.prepare("accepted A").await;
        let answer = submit_pending_answer(pending, Answer::AcceptAndPair).unwrap();
        let active = Some(ReceiveSession::new(
            answer.session_id.clone(),
            answer.alias.clone(),
            answer.sender,
            answer.files,
        ));
        let mut observation = Some(PrepareObservation {
            session_id: answer.session_id,
            alias: answer.alias,
            lifecycle: lifecycle.clone(),
            presented: true,
            local_cancel_reported: false,
            intent: Some(answer.intent),
        });
        let accepted = tokio::time::timeout(Duration::from_secs(2), request)
            .await
            .unwrap()
            .unwrap()
            .unwrap();
        assert_eq!(accepted.status_code, 200);
        assert_eq!(lifecycle.outcome(), PrepareOutcome::Accepted);
        // The native acceptance won before the CLI observed it. Its pairing
        // decision remains available even when local cancellation follows.
        let mut receives = Receives {
            active,
            ..Default::default()
        };
        assert!(
            receives
                .cancel_active(&fixture.server, &mut observation)
                .await
                .unwrap()
                .is_some()
        );
        assert_eq!(
            receives.take_finished().unwrap().ended,
            Some(ReceiveEnd::CancelledLocally)
        );
        let observed = observation.take().unwrap();
        assert!(!observed.local_cancel_reported);
        assert_eq!(
            confirm_decision_intent(lifecycle.outcome(), observed.intent),
            Some(DecisionIntent::Accept {
                pair_fingerprint: Some(fixture.fingerprint.clone())
            }),
        );
    }

    #[tokio::test(flavor = "current_thread")]
    async fn already_settled_abort_cannot_be_overwritten_by_new_local_report() {
        use super::{
            PrepareObservation, PrepareOutcome, PrepareTerminalEffect, reconcile_prepare_terminal,
        };
        let mut fixture = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let (pending, lifecycle, request) = fixture.prepare("remote settled A").await;
        let session_id = pending.session_id.clone();
        let active = Some(ReceiveSession::new(
            session_id.clone(),
            pending.alias.clone(),
            pending.sender.clone(),
            pending.files.clone(),
        ));
        let mut observation = Some(PrepareObservation {
            session_id: session_id.clone(),
            alias: pending.alias.clone(),
            lifecycle: lifecycle.clone(),
            presented: true,
            local_cancel_reported: false,
            intent: None,
        });
        fixture
            .client
            .cancel(
                ProtocolType::Https,
                "127.0.0.1",
                fixture.server.port(),
                &session_id,
            )
            .await
            .unwrap();
        expect_prepare_status(request, 403).await;
        let event = fixture.next_event().await;
        assert!(
            matches!(event, super::ServerEventV2::PrepareUploadAborted { session_id: id, .. } if id == session_id)
        );
        assert_eq!(lifecycle.outcome(), PrepareOutcome::Aborted);
        // An already-visible provisional progress for A must be reconciled
        // as cancelled by the peer; local cancel may not steal its ending.
        let mut receives = Receives {
            active,
            ..Default::default()
        };
        assert!(
            receives
                .cancel_active(&fixture.server, &mut observation)
                .await
                .unwrap()
                .is_none()
        );
        let mut active = receives.active;
        let observed = observation.take().unwrap();
        assert!(!observed.local_cancel_reported);
        let mut pending = None;
        assert_eq!(
            reconcile_prepare_terminal(&observed, lifecycle.outcome(), &mut pending, &mut active),
            Some(PrepareTerminalEffect::ActiveEnded),
        );
        assert!(matches!(
            active.unwrap().ended,
            Some(ReceiveEnd::Native(SessionEndReasonV2::Cancelled))
        ));
        assert!(pending.is_none());
    }

    #[tokio::test(flavor = "current_thread")]
    async fn local_cancel_counts_late_writer_once_and_keeps_replacement_independent() {
        let mut fixture = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let (mut a, mut tokens) = fixture.accept_files("A", &["file", "other"]).await;
        let (attempt, result) = fixture
            .upload_before_dispatch(&mut a, tokens.remove("file").unwrap())
            .await;
        let id = a.session_id.clone();
        let mut receives = Receives {
            active: Some(a),
            ..Default::default()
        };
        let mut observed = None;
        let (cancelled, _) = receives
            .cancel_active(&fixture.server, &mut observed)
            .await
            .unwrap()
            .unwrap();
        assert_eq!(cancelled, id);
        assert!(
            receives
                .cancel_active(&fixture.server, &mut observed)
                .await
                .unwrap()
                .is_none()
        );
        assert!(receives.take_finished().is_none());
        assert!(receives.can_start());
        assert_eq!(receives.settling.len(), 1);

        let (mut b, _) = fixture.accept_files("B", &["file"]).await;
        assert!(begin_accounting(&mut b, "file", "new"));
        receives.active = Some(b);
        assert!(receives.account(&id, "file", "new", true).is_none());
        assert!(
            receives
                .account(&id, "file", &attempt, result.is_ok())
                .is_some()
        );
        let completed = receives.take_finished().unwrap();
        assert_eq!(
            completed.summary(),
            "A: You cancelled (1 of 2 files received)"
        );
        assert_eq!(completed.finalized_bytes, 1);
        assert!(receives.account(&id, "file", &attempt, false).is_none());
        assert!(receives.take_finished().is_none());
        let b = receives.active.as_ref().unwrap();
        assert_eq!(b.finished_files, 0);
        assert!(b.has_unsettled_attempts());
        assert!(fixture.server.cancel_v2_session(&b.session_id).await);
    }

    #[tokio::test(flavor = "current_thread")]
    async fn completed_upload_wins_before_local_cancel_even_with_queued_result() {
        let mut fixture = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let (mut a, mut tokens) = fixture.accept_files("A", &["file"]).await;
        let (attempt, result) = fixture
            .upload_before_dispatch(&mut a, tokens.remove("file").unwrap())
            .await;
        let id = a.session_id.clone();
        let mut receives = Receives {
            active: Some(a),
            ..Default::default()
        };
        assert!(
            receives
                .cancel_active(&fixture.server, &mut None)
                .await
                .unwrap()
                .is_none()
        );
        assert!(receives.active.as_mut().unwrap().reconcile_terminal());
        assert!(receives.take_finished().is_none());
        assert!(
            receives
                .account(&id, "file", &attempt, result.is_ok())
                .is_some()
        );
        let completed = receives.take_finished().unwrap();
        assert_eq!(
            completed.ended,
            Some(ReceiveEnd::Native(SessionEndReasonV2::Finished))
        );
        assert!(completed.summary().starts_with("A: Received 1 file ("));
        assert!(receives.take_finished().is_none());
    }

    #[tokio::test(flavor = "current_thread")]
    async fn cancelled_receives_share_the_settlement_limit_and_drain_on_exit() {
        use super::super::{AppEvent, drain_receive_results};
        let mut fixture = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let mut receives = Receives::default();
        let uploads = tokio_util::task::TaskTracker::new();
        let (tx, mut rx) = mpsc::channel(1);
        assert!(tx.try_send(AppEvent::Tick).is_ok());
        for n in 0..super::MAX_SETTLING_RECEIVES {
            assert!(receives.can_start());
            let (mut session, _) = fixture.accept_files("old", &["file"]).await;
            let attempt_id = n.to_string();
            assert!(begin_accounting(&mut session, "file", &attempt_id));
            receives.active = Some(session);
            let (session_id, _) = receives
                .cancel_active(&fixture.server, &mut None)
                .await
                .unwrap()
                .unwrap();
            assert!(receives.take_finished().is_none());
            let results = tx.clone();
            uploads.spawn(async move {
                assert!(
                    results
                        .send(AppEvent::ReceiveFileResult {
                            session_id,
                            file_id: "file".into(),
                            attempt_id,
                            result: Err(ReceiveError::CancelledByReceiver),
                        })
                        .await
                        .is_ok()
                );
            });
        }
        assert!(!receives.can_start());
        let mut summaries = 0;
        drain_receive_results(uploads, &mut rx, |session, file, attempt, result| {
            assert!(
                receives
                    .account(&session, &file, &attempt, result.is_ok())
                    .is_some()
            );
            let ended = receives.take_finished().unwrap();
            assert_eq!(ended.session_id, session);
            assert_eq!(
                ended.summary(),
                "old: You cancelled (0 of 1 files received)"
            );
            summaries += 1;
        })
        .await;
        assert_eq!(summaries, super::MAX_SETTLING_RECEIVES);
        assert!(receives.can_start());
        assert!(receives.settling.is_empty());
    }

    #[tokio::test(flavor = "current_thread")]
    async fn active_cli_terminal_survives_full_queue_and_cannot_change_replacement_receive() {
        let mut fixture = ActualPrepareFixture::start(Duration::from_secs(2)).await;
        let (pending, lifecycle, request) = fixture.prepare("accepted A").await;
        let answer = super::submit_pending_answer(pending, super::Answer::Accept).unwrap();
        let observed = super::PrepareObservation {
            session_id: answer.session_id.clone(),
            alias: answer.alias.clone(),
            lifecycle,
            presented: true,
            local_cancel_reported: false,
            intent: Some(answer.intent),
        };
        let mut a =
            ReceiveSession::new(answer.session_id, answer.alias, answer.sender, answer.files);
        let response = tokio::time::timeout(Duration::from_secs(2), request)
            .await
            .unwrap()
            .unwrap()
            .unwrap();
        assert_eq!(response.status_code, 200);
        a.observe_accepted(&observed);
        assert_eq!(
            a.lifecycle.as_ref().unwrap().outcome(),
            super::ActiveSessionOutcome::Receiving
        );

        for _ in 0..8 {
            fixture
                .event_tx
                .try_send(super::ServerEventV2::ListenerFailed {
                    error: "occupying queue".into(),
                })
                .unwrap();
        }
        fixture
            .client
            .cancel(
                ProtocolType::Https,
                "127.0.0.1",
                fixture.server.port(),
                &a.session_id,
            )
            .await
            .unwrap();
        tokio::time::sleep(Duration::from_millis(200)).await;
        for _ in 0..8 {
            assert!(matches!(
                fixture.events.try_recv().unwrap(),
                super::ServerEventV2::ListenerFailed { .. }
            ));
        }
        assert!(matches!(
            fixture.events.try_recv(),
            Err(mpsc::error::TryRecvError::Empty)
        ));
        assert!(begin_accounting(&mut a, "file", "old-attempt"));
        assert!(a.reconcile_terminal());
        assert_eq!(
            a.ended,
            Some(ReceiveEnd::Native(SessionEndReasonV2::Cancelled))
        );
        assert!(!a.reconcile_terminal());
        let old_id = a.session_id.clone();
        let mut receives = super::Receives {
            active: Some(a),
            ..Default::default()
        };
        assert!(receives.take_finished().is_none());
        assert!(receives.can_start());

        let (pending, b_lifecycle, request) = fixture.prepare("replacement B").await;
        let answer = super::submit_pending_answer(pending, super::Answer::Accept).unwrap();
        let b_observed = super::PrepareObservation {
            session_id: answer.session_id.clone(),
            alias: answer.alias.clone(),
            lifecycle: b_lifecycle,
            presented: true,
            local_cancel_reported: false,
            intent: Some(answer.intent),
        };
        let mut b =
            ReceiveSession::new(answer.session_id, answer.alias, answer.sender, answer.files);
        assert_eq!(request.await.unwrap().unwrap().status_code, 200);
        b.observe_accepted(&observed);
        assert!(b.lifecycle.is_none(), "A authority cannot be attached to B");
        b.observe_accepted(&b_observed);
        assert!(!b.reconcile_terminal());
        assert!(b.ended.is_none());
        assert!(begin_accounting(&mut b, "file", "new-attempt"));
        receives.active = Some(b);
        assert!(!receives.can_start());
        assert!(
            receives
                .account(&old_id, "file", "new-attempt", true)
                .is_none()
        );
        assert!(
            receives
                .account(&old_id, "file", "old-attempt", true)
                .is_some()
        );
        let completed = receives.take_finished().unwrap();
        assert_eq!(completed.session_id, old_id);
        assert_eq!(completed.finished_files, 1);
        assert_eq!(
            completed.ended,
            Some(ReceiveEnd::Native(SessionEndReasonV2::Cancelled))
        );
        assert_eq!(
            completed.summary(),
            "accepted A: Cancelled by sender (1 of 1 files received)"
        );
        assert!(
            receives
                .account(&old_id, "file", "old-attempt", true)
                .is_none()
        );
        assert!(receives.take_finished().is_none());
        let mut b = receives.active.take().unwrap();
        assert_eq!(b.finished_files, 0);
        assert!(b.has_unsettled_attempts());
        assert!(fixture.server.cancel_v2_session(&b.session_id).await);
        assert_eq!(
            b.lifecycle.as_ref().unwrap().outcome(),
            super::ActiveSessionOutcome::RetiredLocally
        );
        assert!(
            !b.reconcile_terminal(),
            "local cancellation must not synthesize a remote/finished terminal"
        );
    }

    fn pending_for_pair(
        verified: bool,
    ) -> (
        super::PendingReceive,
        oneshot::Receiver<super::PrepareUploadDecisionV2>,
    ) {
        let (decision_tx, decision_rx) = oneshot::channel();
        (
            super::PendingReceive {
                session_id: "synthetic-pair".into(),
                alias: "synthetic sender".into(),
                sender: SenderTarget {
                    host: "127.0.0.1".into(),
                    port: 53317,
                    protocol: ProtocolType::Https,
                    fingerprint: "verified-fixture".into(),
                },
                verified,
                files: text_request("abc", 3),
                decision_tx,
            },
            decision_rx,
        )
    }

    #[test]
    fn expired_or_closed_answer_never_yields_a_pairing_authorization() {
        let (pending, receiver) = pending_for_pair(true);
        drop(receiver);
        assert!(super::submit_pending_answer(pending, super::Answer::AcceptAndPair).is_none());

        // Even a successfully enqueued accept can lose native's expiry race.
        let (pending, mut receiver) = pending_for_pair(true);
        let submitted =
            super::submit_pending_answer(pending, super::Answer::AcceptAndPair).unwrap();
        assert!(matches!(
            receiver.try_recv().unwrap(),
            super::PrepareUploadDecisionV2::Accept(_)
        ));
        assert!(
            super::confirm_decision_intent(super::PrepareOutcome::Expired, Some(submitted.intent))
                .is_none()
        );

        let (pending, mut receiver) = pending_for_pair(true);
        let submitted =
            super::submit_pending_answer(pending, super::Answer::AcceptAndPair).unwrap();
        assert!(matches!(
            receiver.try_recv().unwrap(),
            super::PrepareUploadDecisionV2::Accept(_)
        ));
        assert!(
            super::confirm_decision_intent(super::PrepareOutcome::Aborted, Some(submitted.intent))
                .is_none()
        );
    }

    #[test]
    fn only_confirmed_accepted_and_verified_answer_can_authorize_pairing() {
        for verified in [true, false] {
            let (pending, mut receiver) = pending_for_pair(verified);
            let submitted =
                super::submit_pending_answer(pending, super::Answer::AcceptAndPair).unwrap();
            assert!(matches!(
                receiver.try_recv().unwrap(),
                super::PrepareUploadDecisionV2::Accept(_)
            ));
            let confirmed = super::confirm_decision_intent(
                super::PrepareOutcome::Accepted,
                Some(submitted.intent),
            );
            assert_eq!(
                confirmed,
                Some(super::DecisionIntent::Accept {
                    pair_fingerprint: verified.then(|| "verified-fixture".into()),
                })
            );
        }
        let (pending, mut receiver) = pending_for_pair(true);
        let submitted = super::submit_pending_answer(pending, super::Answer::Decline).unwrap();
        assert!(matches!(
            receiver.try_recv().unwrap(),
            super::PrepareUploadDecisionV2::Decline
        ));
        assert_eq!(
            super::confirm_decision_intent(super::PrepareOutcome::Declined, Some(submitted.intent)),
            Some(super::DecisionIntent::Decline)
        );
    }

    fn accounting_fixture() -> ReceiveSession {
        let mut files = text_request("a", 1);
        let mut second = files["id"].clone();
        second.id = "missing".into();
        second.file_name = "missing.bin".into();
        files.insert(second.id.clone(), second);
        ReceiveSession::new(
            "accounting".into(),
            "fixture".into(),
            SenderTarget {
                host: "127.0.0.1".into(),
                port: 53317,
                protocol: ProtocolType::Http,
                fingerprint: "synthetic".into(),
            },
            files,
        )
    }

    fn begin_accounting(session: &mut ReceiveSession, file_id: &str, attempt_id: &str) -> bool {
        session.begin_file_attempt(file_id, attempt_id, Arc::new(AtomicU64::new(0)))
    }

    #[test]
    fn bounded_settlement_keeps_only_exact_unreported_attempts() {
        let mut receives = super::Receives::default();
        for n in 0..super::MAX_SETTLING_RECEIVES {
            assert!(receives.can_start());
            let mut a = accounting_fixture();
            assert!(begin_accounting(&mut a, "id", &n.to_string()));
            a.ended = Some(ReceiveEnd::Native(SessionEndReasonV2::Finished));
            receives.active = Some(a);
            assert!(receives.take_finished().is_none());
        }
        assert!(!receives.can_start());
        for n in (0..super::MAX_SETTLING_RECEIVES).rev() {
            let attempt = n.to_string();
            assert!(
                receives
                    .account("accounting", "id", &attempt, false)
                    .is_some()
            );
            let summary = receives.take_finished().unwrap();
            assert!(summary.finished_summary().contains("2 failed"));
            assert!(receives.can_start());
            assert!(
                receives
                    .account("accounting", "id", &attempt, true)
                    .is_none()
            );
        }
        assert!(receives.settling.is_empty());
    }

    #[test]
    fn accounting_missing_accepted_result_is_a_finished_failure() {
        let mut session = accounting_fixture();
        assert!(begin_accounting(&mut session, "id", "first"));
        assert!(session.account_file_result("id", "first", true));
        assert!(!session.has_unsettled_attempts());
        assert!(
            session.finished_summary().contains("1 failed"),
            "missing accepted target must not look successful"
        );
    }

    #[test]
    fn accounting_duplicate_file_result_does_not_double_count_success() {
        let mut session = accounting_fixture();
        assert!(begin_accounting(&mut session, "id", "first"));
        assert!(!begin_accounting(&mut session, "id", "first"));
        assert!(session.account_file_result("id", "first", true));
        assert!(!session.account_file_result("id", "first", true));
        assert!(!begin_accounting(
            &mut session,
            "id",
            "not-a-retry-after-success"
        ));
        assert_eq!(session.finished_files, 1);
        assert_eq!(session.finalized_bytes, 1);
    }

    #[test]
    fn accounting_unoffered_result_cannot_count_success() {
        let mut session = accounting_fixture();
        assert!(!begin_accounting(&mut session, "foreign", "unknown"));
        assert!(!session.account_file_result("foreign", "unknown", true));
        assert!(!session.account_file_result("id", "never-claimed", true));
        assert_eq!(session.finished_files, 0);
    }

    #[test]
    fn accounting_successful_retry_replaces_prior_failure() {
        let mut session = accounting_fixture();
        assert!(begin_accounting(&mut session, "id", "old"));
        assert!(session.account_file_result("id", "old", false));
        assert!(begin_accounting(&mut session, "id", "new"));
        assert_eq!(session.failed_files, 0);
        assert!(!session.account_file_result("id", "old", true));
        assert!(session.has_unsettled_attempts());
        assert!(session.account_file_result("id", "new", true));
        assert!(!session.account_file_result("id", "old", false));
        assert!(!session.account_file_result("id", "new", true));
        assert_eq!(session.finished_files, 1);
        assert_eq!(session.failed_files, 0);
        assert_eq!(session.finalized_bytes, 1);
        assert!(!session.has_unsettled_attempts());
    }
    fn text_request(preview: &str, size: u64) -> HashMap<String, FileDto> {
        let file = FileDto {
            id: "id".to_string(),
            file_name: "id.txt".to_string(),
            size,
            file_type: "text/plain".to_string(),
            sha256: None,
            preview: Some(preview.to_string()),
            metadata: None,
        };
        HashMap::from([(file.id.clone(), file)])
    }

    #[test]
    fn expired_pending_request_releases_its_exact_decision_and_never_other_work() {
        let sender = SenderTarget {
            host: "127.0.0.1".into(),
            port: 53317,
            protocol: ProtocolType::Http,
            fingerprint: "synthetic".into(),
        };
        let (a_tx, mut a_rx) = oneshot::channel();
        let mut pending = Some(PendingReceive {
            session_id: "a".into(),
            alias: "old-a".into(),
            sender: sender.clone(),
            verified: false,
            files: text_request("a", 1),
            decision_tx: a_tx,
        });
        let mut active = Some(ReceiveSession::new(
            "active-b".into(),
            "b".into(),
            sender.clone(),
            text_request("b", 1),
        ));

        assert!(matches!(
            apply_receive_session_end(&mut pending, &mut active, "a", SessionEndReasonV2::Expired),
            ReceiveSessionEndEffect::PendingExpired(alias) if alias == "old-a"
        ));
        assert!(pending.is_none());
        assert!(matches!(
            a_rx.try_recv(),
            Err(oneshot::error::TryRecvError::Closed)
        ));
        assert_eq!(active.as_ref().unwrap().session_id, "active-b");
        assert!(active.as_ref().unwrap().ended.is_none());

        let (c_tx, mut c_rx) = oneshot::channel();
        pending = Some(PendingReceive {
            session_id: "new-c".into(),
            alias: "c".into(),
            sender,
            verified: false,
            files: text_request("c", 1),
            decision_tx: c_tx,
        });
        assert!(matches!(
            apply_receive_session_end(&mut pending, &mut active, "a", SessionEndReasonV2::Expired),
            ReceiveSessionEndEffect::Ignored
        ));
        assert_eq!(pending.as_ref().unwrap().session_id, "new-c");
        assert!(matches!(
            c_rx.try_recv(),
            Err(oneshot::error::TryRecvError::Empty)
        ));
        assert!(active.as_ref().unwrap().ended.is_none());

        assert!(matches!(
            apply_receive_session_end(
                &mut pending,
                &mut active,
                "active-b",
                SessionEndReasonV2::Expired
            ),
            ReceiveSessionEndEffect::ActiveEnded
        ));
        assert!(matches!(
            active.as_ref().unwrap().ended,
            Some(ReceiveEnd::Native(SessionEndReasonV2::Expired))
        ));
        assert_eq!(pending.as_ref().unwrap().session_id, "new-c");
        assert!(matches!(
            c_rx.try_recv(),
            Err(oneshot::error::TryRecvError::Empty)
        ));
    }

    #[test]
    fn short_text_is_a_message() {
        assert_eq!(message_of(&text_request("hello", 5)), Some("hello"));
        let limit = "a".repeat(MAX_MESSAGE_BYTES);
        assert_eq!(
            message_of(&text_request(&limit, MAX_MESSAGE_BYTES as u64)),
            Some(limit.as_str())
        );
    }

    #[test]
    fn truncated_or_inconsistent_utf8_preview_is_not_a_message() {
        assert_eq!(message_of(&text_request("short", 6)), None);
        assert_eq!(message_of(&text_request("你好", 2)), None);
        assert_eq!(message_of(&text_request("你好", 6)), Some("你好"));
        assert_eq!(message_of(&text_request("a", 0)), None);
    }

    #[test]
    fn oversized_text_is_received_as_a_file() {
        let text = "a".repeat(MAX_MESSAGE_BYTES + 1);
        assert_eq!(message_of(&text_request(&text, text.len() as u64)), None);
        // A peer cannot bypass the limit by claiming a small size.
        assert_eq!(message_of(&text_request(&text, 1)), None);
        // Nor send a short preview of a large file.
        assert_eq!(message_of(&text_request("preview", 42_000_000)), None);
    }

    /// An upload that is being received, with the ends of it the server has.
    struct Upload {
        path: PathBuf,
        outcome: JoinHandle<ReceiveResult>,
        result_tx: oneshot::Sender<ReceiveResult>,
        progress_tx: mpsc::Sender<u64>,
    }

    fn temp_file() -> crate::util::ReservedFile {
        use std::io::Write;
        let file = crate::util::create_unique(
            &std::env::temp_dir(),
            &format!("kaze-cli-{}", uuid::Uuid::new_v4()),
        )
        .unwrap();
        file.writer().unwrap().write_all(b"first bytes").unwrap();
        file
    }

    async fn start_upload() -> Upload {
        let reservation = temp_file();
        let path = reservation.path.clone();
        let (target_tx, target_rx) = oneshot::channel();
        let progress = Arc::new(AtomicU64::new(0));
        let outcome = tokio::spawn(receive_into(reservation, progress, target_tx));
        match target_rx.await.unwrap() {
            FileUploadTarget::Open {
                result_tx,
                progress_tx,
                ..
            } => Upload {
                path,
                outcome,
                result_tx,
                progress_tx: progress_tx.unwrap(),
            },
            _ => panic!("expected an open reservation"),
        }
    }

    #[tokio::test]
    async fn a_complete_file_is_kept() {
        let upload = start_upload().await;

        drop(upload.progress_tx);
        upload.result_tx.send(Ok(())).unwrap();

        assert_eq!(upload.outcome.await.unwrap(), Ok(()));
        assert_eq!(std::fs::read(&upload.path).unwrap(), b"first bytes");
        std::fs::remove_file(upload.path).unwrap();
    }

    #[tokio::test]
    async fn a_failed_file_is_removed_regardless_of_its_diagnostic() {
        for failure in [
            ReceiveError::ChecksumMismatch,
            ReceiveError::Failed("Receive work durability uncertain: ordinary failure".into()),
        ] {
            let upload = start_upload().await;
            drop(upload.progress_tx);
            upload.result_tx.send(Err(failure.clone())).unwrap();
            assert_eq!(upload.outcome.await.unwrap(), Err(failure));
            assert!(!upload.path.exists());
        }
    }

    #[tokio::test]
    async fn an_aborted_file_is_removed_once_its_writer_is_done() {
        let upload = start_upload().await;

        // The request is gone, but its writer may still hold the reservation.
        upload.result_tx.send(Err(ReceiveError::Aborted)).unwrap();
        tokio::time::sleep(Duration::from_millis(50)).await;
        assert!(upload.path.exists());
        #[cfg(windows)]
        assert!(std::fs::rename(&upload.path, upload.path.with_extension("moved")).is_err());
        drop(upload.progress_tx);

        let error = Err(ReceiveError::Aborted);
        assert_eq!(upload.outcome.await.unwrap(), error);
        assert!(!upload.path.exists());
    }

    #[tokio::test]
    async fn an_uncertain_completed_file_is_retained() {
        for failure in [None, Some(ReceiveError::DurabilityUncertain("sync".into()))] {
            let upload = start_upload().await;
            drop(upload.progress_tx);
            if let Some(error) = failure {
                upload.result_tx.send(Err(error)).unwrap();
            } else {
                drop(upload.result_tx);
            }
            let error = upload.outcome.await.unwrap().unwrap_err();
            assert!(matches!(error, ReceiveError::DurabilityUncertain(_)));
            assert!(error.to_string().contains("retained"));
            assert_eq!(std::fs::read(&upload.path).unwrap(), b"first bytes");
            std::fs::remove_file(upload.path).unwrap();
        }
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn cancellation_preserves_a_replacement_at_the_same_name() {
        let upload = start_upload().await;
        let moved = upload.path.with_extension("moved");
        std::fs::rename(&upload.path, &moved).unwrap();
        std::fs::write(&upload.path, "replacement").unwrap();
        drop(upload.progress_tx);
        upload
            .result_tx
            .send(Err(ReceiveError::CancelledByReceiver))
            .unwrap();
        assert!(upload.outcome.await.unwrap().is_err());
        assert_eq!(std::fs::read(&upload.path).unwrap(), b"replacement");
        std::fs::remove_file(upload.path).unwrap();
        std::fs::remove_file(moved).unwrap();
    }

    #[tokio::test]
    async fn the_file_of_a_request_that_is_already_gone_is_removed() {
        let reservation = temp_file();
        let path = reservation.path.clone();
        let (target_tx, target_rx) = oneshot::channel();
        drop(target_rx);

        let result = receive_into(reservation, Arc::new(AtomicU64::new(0)), target_tx).await;

        assert_eq!(result, Err(ReceiveError::Aborted));
        assert!(!path.exists());
    }
}
