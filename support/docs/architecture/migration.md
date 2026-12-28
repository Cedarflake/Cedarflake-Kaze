# Feature migration

[Architecture](../architecture.md#dependency-direction-and-responsibilities) · [Verification](../verification.md#choosing-checks)

Kaze applies the Clean Architecture dependency rule within each feature.
Change one operation at a time, keeping its public contract, live state owner
and stored identifiers stable. The [feature freeze](../../../AGENTS.md#feature-freeze)
also covers the CLI, host permissions, wire format and user interactions.

## Sequence and exit criteria

| Stage | Boundary | Regression criteria |
| --- | --- | --- |
| 1. [Outgoing transfers](transfers.md#outgoing-transfers) | Bind the session store once. Reuse the same offer across PIN challenges and authorize each upload attempt. | The fifth recipient waits for capacity. A canceled PIN releases its slot. Late or unrelated file events cannot reset an active deadline, retry a completed file or clear a replacement draft. |
| 2. [Incoming transfers](transfers.md#incoming-transfers) | Separate acceptance and publication decisions from listener and prompt ownership. | Partial acceptance, retries and publication stay bound to the original batch. A retired listener cannot dismiss a newer prompt, republish a file or update its successor's port. |
| 3. [History and retention](storage.md#history-and-settings) | Serialize writes from both directions. Keep replay guards through the last queued write or retained retry. | Clear, deletion and eviction survive late results. A genuine retry of a sibling remains visible. Reusing a batch ID cannot revive a retired sender. Settled batches release their metadata. |
| 4. [Workspace](workspace.md) and [discovery](transfers.md#discovery) | Bind picker, sharing, startup and discovery operations to their owners. Keep platform APIs at the edge. | Newer draft edits survive late reads. Recipient identity survives address changes only for authenticated peers. Retired share subscriptions cannot publish new drafts. Returning to a source app leaves accepted sends running. |

## Change control

Capture the affected behavior before moving it. Keep each stage independently
reviewable. Introduce a boundary when a rule or lifetime needs isolation.
Preserve shared values, views and adapters that already satisfy the dependency
rules. Avoid duplicate state and forwarding files.

Compare test cases, outcomes and skips with the same toolchain and native
library. Run the [boundary checks](../verification.md#repository-root) and
[relevant scenarios](../verification.md#real-transfers-and-ui). Trace mismatches
to the owning operation and cover a behavior fix with a failing example.
