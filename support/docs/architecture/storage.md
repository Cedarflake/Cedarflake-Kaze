# Files and profiles

[Architecture](../architecture.md) · [Verification](../verification.md)

## Clipboard delivery

[Clipboard sync](../../../app/lib/feature/clipboard/application/clipboard_sync.dart) is opt-in per
certificate fingerprint. The picker marks explicit clipboard items. A pinned
HTTPS sender sets `metadata.kazeClipboard` only for an entirely marked batch
and an enabled peer. The receiver requires a matching authenticated client,
local permission and a complete inline message or eligible file list. Ordinary
messages, mixed selections and browser shares cannot write to the clipboard.
Each uninterrupted opt-in has a local identity. Senders capture it before
fan-out and receivers at preparation. Disabling sync invalidates queued sends
and writes for that peer, even after re-enabling. Each recipient can stop
waiting for shared file checks independently. Ordinary and mixed sends also
revalidate clipboard sources before the offer and before queuing uploads.
Each attempt checks the open file or Android descriptor before sending. Local
files also retain the volume and file ID where the filesystem provides them.
IDs and cache times stay local. Offers retain the original modification time.
Pending writes recheck permission and coalesce to the most recent delivery.

File sync accepts at most 64 safe leaf names and 128 MiB per batch. The receiver
allocates a private directory and registers each verified file before acknowledging
publication. Before writing the clipboard, the receiver reopens every file
against its local receipt and rechecks device permission. Missing, replaced
or expired files leave the current clipboard intact. The receiver holds file
handles through the platform write and releases them on every exit. One-shot
receive folders and gallery destinations remain available for ordinary transfers.

[Retention receipts](../../../packages/localsend_isolates/rust/src/api/receive_journal/clipboard_cache.rs)
bind the local batch, directory, file identity, size and change time. Expiry is
24 hours from publication. The [queue](../../../app/lib/feature/clipboard/application/clipboard_retention.dart)
loads receipts on startup and retries a failed load on resume. Busy entries
retry after 30 minutes, then wait for a clipboard change, resume or restart.
The queue subscribes before the retry and coalesces releases during the check.
History removal never deletes files. Expiry clears only the reference
to a confirmed retired copy. Startup can reclaim an empty reservation only
with a matching signed directory identity and an exclusive publisher lease.

## Destinations and ownership

[Source references](../../../app/lib/feature/selection/application/source_references.dart) track
selected files across drafts and sessions. A path or URI alone confers no deletion
rights. The [one-shot Explorer folder](../../../app/lib/provider/next_receive_folder_provider.dart)
applies to the matching accepted file batch. Declines, messages, anonymous requests
and stale decisions preserve the selection. The default destination stays unchanged.

[Receive storage](../../../packages/localsend_isolates/lib/src/task/server/storage)
validates peer-supplied relative names, containment and link boundaries. New
targets are exclusive. A retry may reopen only its own verified target. Cleanup
requires proof of ownership, an incomplete result and release of the last writer.
Verified or uncertain copies survive publication errors. Gallery failures report
the actual fallback location.

- **Windows.** On local NTFS and ReFS volumes, the authenticated
  [journal](../../../packages/localsend_isolates/rust/src/api/receive_journal.rs)
  binds the parent, staging directory and file to physical identities. Publication
  renames the verified handle without replacement. Startup examines records for
  dead processes only. An interrupted write requires a durable writer contract
  and a size below the expected length, or an explicit failure after release.
  Unknown entries, changed identities, extra links, live leases and ambiguous
  results are retained. Empty journals require matching directory, manifest
  and lease identities before removal. Recovery never scans destination
  folders. Other volumes skip crash cleanup.
- **Android.** Android 10+ uses pending MediaStore rows for Downloads, photos and
  videos. A user-selected folder uses its document tree.
  [Document identity checks](../../../app/android/app/src/main/kotlin/org/localsend/localsend_app/SafDocumentProof.kt)
  precede destructive opens. Receipts use the verified provider name after
  collision handling. Retries retain the same opaque document URI.
- **CLI.** The receiver holds the exclusive destination handle through validation.
  Windows cleanup acts on that handle. Unix cleanup also checks the name against
  the open file and refuses changed or multiply linked targets. Local
  cancellation releases the active slot and waits for started writers in the
  bounded settlement queue before reporting the received count.

## History and settings

The [incoming recorder](../../../app/lib/feature/history/application/incoming_history_recorder.dart)
tracks published receipts. The [outgoing recorder](../../../app/lib/feature/history/application/outgoing_history_recorder.dart)
captures terminal outcomes. Both check the history preference at capture and
again at persistence. An undelivered message stores the outcome without its body.
A retry replaces the prior result in place only when its end time is newer.
[History state](../../../app/lib/provider/receive_history_provider.dart) serializes
updates, retains 30 batches and counts up to 30 ungrouped legacy items separately.
Batched writes have three attempts. The recorder retries pending outgoing
snapshots on resume or after a successful outgoing write. Clearing history
also retires pending generations. Dismissing a preview preserves history.
Removing a record preserves its file. Batch summaries use the remaining files
and retain session-level reasons such as rejection and timeout.

The [incoming history ledger](../../../app/lib/feature/history/domain/incoming_history_ledger.dart)
tracks each listener's accepted local batch, unfinished uploads and queued
writes. A sender cancellation can correct a failed row only for a stream
the worker identified as interrupted in the same batch. Published files
and storage errors retain their results. A late publication can replace an
interrupted row after a listener restart. A committed deletion or clear hides the affected rows, and eviction
retires the whole batch. Failed edits leave the original receipt eligible.
The last writer releases the guard once the listener and uploads finish.

The [outgoing history rules](../../../app/lib/feature/history/domain/outgoing_history_generation.dart)
compare terminal timestamps within a local batch. A clear suppresses the
observed results until those files are retried. An explicit deletion also
survives a later retry. The ledger retains guards while the sender, a queued
write or a pending retry owns the batch, even after eviction. Retiring the
sender stops new captures. The last settled write releases the guards.
A reused batch ID never authorizes a callback from an earlier sender.

[PersistenceService](../../../app/lib/service/persistence/persistence_service.dart)
owns settings, serialization and migrations. Kaze profiles, identity, favorites,
Explorer entries and portable settings remain independent of LocalSend.
Private paths, payloads, tokens, PINs and keys must stay out of published diagnostics.
