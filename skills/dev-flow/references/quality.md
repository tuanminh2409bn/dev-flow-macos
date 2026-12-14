# Requirements, impact and correctness

## Establish what success means

Use the user's requirements, accepted examples, applicable project specifications and existing compatibility promises. Separate an intentional behavior change from a defect in the current implementation. Resolve meaningful conflicts before relying on a test or snapshot as the expected result. Seek clarification only for consequential gaps that available evidence cannot resolve.

For each material rule identify the actor, permissions, starting state, action, expected result and forbidden side effects. Include at least one preserved behavior and a rejection case where applicable. Keep this in the task plan unless a durable specification was requested.

Example for a stock reservation with one unit left and no backorders allowed:

| Event | Expected durable result |
| --- | --- |
| Two distinct orders compete | Exactly one reservation, zero remaining, no losing order charged |
| Winning request is replayed after a lost response | Same logical reservation and charge count under the replay contract |
| Unauthorized caller tries to reserve | No reservation, charge, stock change or fulfillment event |

Adapt the examples to the actual policy. Never silently invent a pricing, rounding, refund, permission or stock rule.

## Trace impact before selecting tests

- Trace from the changed rule to callers, stored and serialized data, then through relevant indirect consumers. Check registrations, event names, jobs, configuration, flags and generated clients when a symbol search misses dynamic links.
- For a price change, check invoices, taxes, discounts, refunds, reports and historical orders where connected. Identify which records must retain their original amounts. For shared UI check representative consumers and alternate input methods.
- For each affected boundary identify an owner of the rule, what might break and a check capable of detecting it. Follow downstream effects until material risks have evidence or explicit open questions. Keep edits within the requested scope.

## Protect the rule in code

Validate external input at the owning boundary. Handle missing, empty, malformed, oversized and stale values according to contract. Preserve meaningful errors. Avoid silent defaults that turn a failure into apparent success.

Check units, precision, time zones and ordering. Protect durable writes against duplicates and competing requests at the authoritative layer. Disabling a button alone cannot enforce uniqueness. Separate retryable failure from an unknown outcome after a timeout. Preserve existing lifecycle, cancellation and resource cleanup semantics.

Translate the affected rules into [test cases](testing-strategy.md). For server state changes use [business rules](backend-business-logic.md) and [database guidance](data-and-contracts.md) as applicable.
