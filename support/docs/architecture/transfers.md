# Transfer boundaries

[Architecture](../architecture.md) · [Verification](../verification.md)

[Send and receive feedback](../../../app/lib/feature/transfer/application/transfer_feedback.dart)
describe effects. The [presentation binding](../../../app/lib/provider/transfer_presentation_provider.dart)
connects them to the [router adapter](../../../app/lib/pages/transfer/router_transfer_presentation.dart)
that renders prompts and routes.

## Outgoing transfers

The workspace and the [batch scheduler](../../../app/lib/feature/transfer/application/send_batch_workflow.dart)
use [OutgoingSessions](../../../app/lib/feature/transfer/application/outgoing_sessions.dart).
[SendNotifier](../../../app/lib/provider/network/send_provider.dart) owns the live session map.
The [outgoing workflow](../../../app/lib/feature/transfer/application/outgoing_transfer_workflow.dart)
uses that map throughout negotiation, upload, cancellation and settlement.
Session creation assigns an ID. Only delivery counts toward clearing the
[original draft](workspace.md#selection-and-recipients).

| Operation | Owner | Invariant |
| --- | --- | --- |
| Stage files and calculate checksums | [Offer preparation](../../../app/lib/feature/transfer/application/send_offer.dart) | IDs precede reads. Failed optional hashes leave the file eligible. Cancellation prevents another read. |
| Request acceptance | [Negotiation](../../../app/lib/feature/transfer/application/send_negotiation.dart) | PIN retries keep the selected peer and offer. Recheck consent and session ownership after waiting. |
| Classify a reply | [Prepare outcome](../../../app/lib/feature/transfer/domain/prepare_upload_outcome.dart) | An accepted subset carries exact file tokens. Only a complete inline message qualifies for delivery without an upload. |
| Dispatch or retry | [Upload attempt](../../../app/lib/feature/transfer/application/upload_attempt.dart) | The file that exposed the retry must still belong to the same attempt. Only accepted sources reach the worker. Events for other files cannot reset the attempt deadline. |
| Settle | [Send result](../../../app/lib/feature/transfer/domain/send_result.dart) | Cancellation updates queued and running files. An earlier failure keeps its status regardless of diagnostic text. |

Canceling a queued PIN prompt releases that recipient immediately. A pending
network response can still contain an accepted session ID. The
[retirement coordinator](../../../app/lib/feature/transfer/application/remote_send_retirement.dart)
keeps the next offer to that peer waiting until the exact remote cancellation
has been registered and acknowledged. Retiring the local session releases the
acknowledgement. Unanswered cancellation requests still block the affected peer.
Other peers can continue. A receiver cancellation revokes outstanding retries
without changing the recorded failure. An early cancellation applies only to
offers already waiting for a response from that address.

## Incoming transfers

[ServerService](../../../app/lib/provider/network/server/server_provider.dart)
owns the listener generation, subscription, startup and stop sequence. Its
[session owner](../../../app/lib/feature/transfer/application/server_session_owner.dart) exposes
separate receive and web-download operations. The
[restart workflow](../../../app/lib/feature/transfer/application/bound_settings.dart)
checks the listener identity before updating the form, saving settings and
refreshing discovery.

The [receive rules](../../../app/lib/feature/transfer/domain/receive_decision.dart)
check whether files require review and validate the selected IDs at both the
prompt and the listener. The [receive workflow](../../../app/lib/feature/transfer/application/incoming_receive_workflow.dart)
retains skipped entries in live progress. Receive edits change only the final
filename. Automatic extension handling preserves the original case and ignores
dots in folder names and the leading dot of hidden files. Desktop quick-save
notifications count only published files when choosing between opening a file
and its folder.

The phone's receiver switch changes the current listener without changing startup
preferences. Its pending operation survives sheet dismissal. Before stopping, the
serialized operation rechecks the listener, incoming preparation, active transfers
and browser sharing. An unconfirmed stop can be retried without binding a new port.

## Session identity and completion

- Routes bind direction, session ID and role. A prompt, its options and its
  confirmation expire with the request. Automatic dismissal requires a successful
  terminal session and a nonempty set of finished or skipped files.
- An upload attempt belongs to a specific session and file. Receive progress,
  errors and publication receipts also carry the local batch ID. Late results
  may update their own history only.
- Changing send mode archives only the captured terminal results still current
  after persistence. Retries and active transfers retain their sources,
  notifications and background policy.
- The progress page, workspace, taskbar and notifications share one
  [session measurement](../../../app/lib/feature/transfer/application/transfer_progress.dart).
  Both byte counts use the same files. Sends exclude skipped files even if they
  still have progress. Receipts include only files with an accepted name.
  Finished files count in full even if the last progress update was lost.
  The taskbar sums active sessions. The [notification service](../../../packages/localsend_isolates/lib/util/transfer_notification.dart)
  aggregates updates and manages the foreground service.
- Quick receive retires only the matching route. A passive completion notice
  preserves access to the received item when another route is active.

## Isolates and lifetimes

[Parent actions](../../../packages/localsend_isolates/lib/src/isolate/parent/actions.dart)
dispatch discovery, upload and server work to separate children. The parent
publishes [configuration](../../../packages/localsend_isolates/lib/src/isolate/parent/actions_sync.dart)
before startup. Both ends share [typed messages](../../../packages/localsend_isolates/lib/src/isolate/dto).
[Task services](../../../packages/localsend_isolates/lib/src/task/README.md) implement
operations without importing dispatchers.

The [server isolate](../../../packages/localsend_isolates/lib/src/isolate/child/server_isolate.dart)
projects native events into [application events](../../../packages/localsend_isolates/lib/server_events.dart).
The [receive coordinator](../../../packages/localsend_isolates/lib/src/isolate/child/server/receive_session_coordinator.dart)
owns accepted configuration, per-file queues, attempt IDs and work permits.
[Upload transport](../../../app/lib/service/transport/isolate_upload_transport.dart)
cancels individual tasks and recovers idle workers. A retired worker retains its
outstanding reservations until the corresponding work settles.

| Resource | Limit |
| --- | --- |
| Native listeners per process | 64 connections total, 8 per non-loopback IP, 4 concurrent batch parsers |
| Native file attempts | 16 across listener generations, held until writer release |
| Receive queues | 16 unfinished files, 4 platform operations across worker generations |
| CLI | 4 retired batches with unsettled writer results. A full backlog rejects new file batches |
| TLS handshake, request headers, control body | 30 seconds each |
| Streaming payload | 90 seconds without byte progress, including receive backpressure and writer stalls |
| Sender wait for publication and acknowledgement | 12 minutes after payload transfer |
| Cancellation request and acknowledgement | 5 seconds total |

The UI and foreground notification hide live estimates after three seconds
without byte progress. A notification refresh samples the latest progress of
each session, including the last change inside its 500 ms update interval.
Duplicate progress and empty chunks leave the idle deadline unchanged. Writers
retain their targets across disconnects. A stalled attempt cannot publish a file.

## HTTP and peer identity

The [Rust server](../../../packages/core/src/http/server/mod.rs) implements LocalSend v2,
browser transfers and token-protected local activation. The
[bridge](../../../packages/localsend_isolates/rust/src/api/server.rs) retains one-shot
responders in Rust. [Application routing](../../../app/lib/feature/transfer/application/app_server_event_router.dart)
dispatches registration, receive decisions, web requests, cancellation and
listener failures.

[Peer registration](../../../app/lib/service/network/peer_registration.dart) selects
first-use or pinned identity checks. The [client adapter](../../../app/lib/service/transport/native_peer_transport.dart)
validates HTTPS peers against their certificate. Only a verified client
certificate supplies `senderFingerprint`. Plain HTTP and anonymous TLS requests
cannot inherit a favorite's automatic acceptance, nickname or one-shot destination.
Remote cancellation requires a matching peer and session.

### File transfer

1. [Prepare](../../../packages/core/src/http/server/v2.rs) validates a nonempty set of
   unique file IDs matching their map keys. The listener admits one active
   upload session. Invalid or abandoned decisions release the pending slot.
2. HTTP 200 requires a session ID and a nonempty subset of offered IDs with
   nonempty tokens. Unaccepted files are skipped. HTTP 204 confirms delivery only
   for a single complete inline text item matching its declared UTF-8 byte length.
   Other 204 responses leave the draft and recipient memory unchanged. The
   matching native receipt completes delivery before the reader opens, copies
   or dismisses the message. Opening a link always requires a separate action.
3. The [receive runtime](../../../packages/core/src/http/server/v2/receive_session.rs)
   validates each attempt. The writer releases its target before publication.
   The CLI and Dart bridge use [typed outcomes](../../../packages/core/src/http/server/common/save.rs)
   to decide whether to retain, retry or discard owned work. Only an explicit
   grant permits publication. A missing writer result after handoff preserves
   the work copy for recovery.
   [Publication](../../../packages/localsend_isolates/lib/src/task/server/storage/file_publisher.dart)
   must acknowledge the actual saved result before HTTP success. A checksum
   mismatch retains the target only while the token has attempts left. History
   writes have independent outcomes.
4. The [upload worker](../../../packages/localsend_isolates/lib/src/isolate/child/upload_isolate.dart)
   reports whether the same file token can be retried. Failures opening or
   verifying the local source before upload and a v2 capacity rejection before
   the file was claimed leave the file pending. The [protocol layer](../../../packages/core/src/http/mod.rs)
   distinguishes legacy 410 and 503 responses by status and wire message
   before passing the rejection reason to the app or CLI. Once the outcome
   is uncertain or terminal, the sender discards the token. The bridge confirms
   success only after the peer acknowledges the upload. A closed progress stream
   without that confirmation fails the attempt. Both progress views use the same
   [retry action](../../../app/lib/widget/transfer_actions.dart) for failed files
   with a retained token after the original workers have stopped.

### Browser and signaling

Browser uploads use v2. Each new browser request has a separate random identifier,
including requests from the same IP address. A reload or download must present
the accepted identifier from that address. A disconnect or decision timeout
retires only its pending prompt. Each offer bounds pending and accepted sessions
by the server's total and per-address connection limits.
The server holds memory-only sources for the lifetime of the offer. File paths
and Android descriptors resolve on demand.
The [archive endpoint](../../../packages/core/src/http/server/web/archive.rs)
`POST /api/localsend/v2/download-archive` resolves repeated `fileId` fields against
the offer and streams one source at a time until completion or disconnect.
Changing either PIN restarts the listener. [Web assets](../../../packages/core/assets/web)
ship with core.

WebRTC is disabled. Its [adapter](../../../app/lib/service/transport/native_signaling_transport.dart)
owns SDP, native connection handles and ephemeral keys.

## Discovery

The [discovery adapter](../../../app/lib/service/transport/isolate_discovery_transport.dart)
manages listening, scans, announcements and bounded observations.
The [discovery session](../../../app/lib/feature/discovery/application/discovery_session.dart)
subscribes before the first scan. Favorite probes wait for the listener.
Observations carry the latest discovery restart ID from the worker. The listener
discards queued events from earlier networks before registering devices.
A completed refresh removes unconfirmed peers only on the same network.
Confirmed peers appear immediately. The optional name cache coalesces changes
by saved device ID and fingerprint, preserving user edits to the address.

[Multicast](../../../packages/core/src/multicast/mod.rs) announces over UDP v2.2.
HTTP replies retain the relevant IPv4 interface or IPv6 link-local scope.
The [device store](../../../packages/core/src/discovery/store.rs) groups observations
by fingerprint, excludes the local device and drops plaintext channels after
pinned HTTPS verification. The [presence monitor](../../../app/lib/feature/discovery/application/peer_presence.dart)
checks up to three known LAN peers every five seconds while the app is visible.
It retries a missed reply before removing an address and considers only
same-protocol alternatives. New registrations, network changes and suspension
invalidate outstanding checks. Favorites and active sessions remain independent.
