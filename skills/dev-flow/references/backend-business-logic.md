# Business rules and integrity

## Define the rule

- Write down the allowed state transitions and invariants from requirements, schema and tests. Identify the authoritative record, transaction boundary and external effects. Preserve existing domain rules if a request changes only transport.

## Check monetary and time boundaries

- For money use the project's exact decimal or minor-unit representation, currency precision and rounding stage. Test totals and reversals. Separate instants from local business dates. Check cutoff times, time zones and daylight-saving transitions where relevant.

## Protect concurrent writes

- For competing writes use the datastore's existing atomic conditional update, constraint, version check or lock strategy. Check affected row counts. A separate availability read cannot guarantee the next write will succeed.
- Keep coupled local changes atomic. Identify how the system recovers if persistence succeeds and external delivery fails. Reuse established outbox, deduplication or reconciliation mechanisms when present. Avoid holding locks during remote I/O.

## Exercise recovery and replay

- For retryable commands define the operation key's scope, payload conflict behavior and replay result. Test a repeated request after a lost response. For the last available unit, synchronize two independent transactions, then assert one successful reservation, zero remaining stock and no losing reservation or duplicate event.
