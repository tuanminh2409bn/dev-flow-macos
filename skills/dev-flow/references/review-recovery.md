# Failure, recovery and final review

## Exercise credible failures

Use disposable fixtures, approved test environments and controlled fault injection. Avoid live accounts, real payments, customer records, shared outages and destructive operations. Bound time and resources. Remove only test resources you own. A simulated exception proves only the path actually exercised.

| Failure point | What to verify |
| --- | --- |
| Invalid or denied request before mutation | Correct error, no protected data returned and no unintended durable effects |
| Connection lost after commit but before response | Read back the outcome, reconcile or replay safely and check counts for duplicates |
| Two writes race or a worker restarts | Coordinate separate sessions, verify invariants after completion, inspect retries and queued effects |
| Client offline, backgrounded, interrupted or disconnected from hardware | Accurate user feedback, safe recovery, retained committed data and working reconnect |
| Storage full, partial write, interrupted upgrade or incompatible version | On a disposable copy check consistency, ability to reopen, repair or restore, and compatibility with supported versions |

Check the recovered state through a fresh session, restart or independent read where applicable. For migration rehearsal use [Data and contracts](data-and-contracts.md). If an important condition cannot be reproduced safely, identify that gap and withhold the affected readiness claim.

## Separate review for High and Critical changes

Use `code-review-and-quality` when requested or a specific review gap needs it. Always perform this review for High and Critical changes. Start a distinct review pass from the original requirements and final diff including tests, configuration and newly added files. Treat the implementation plan as a hypothesis. Reuse an actual requested review when it already covers the same final version.

1. Try to disprove the highest-impact claim. Trace a counterexample through each affected layer. Check denied access, stale data, partial failure, compatibility and concurrent actions where relevant.
2. Review correctness, readability, architecture, security and performance. Look for accidental behavior changes, bypassed checks, ignored errors, unbounded work, unsafe defaults and leaked resources.
3. Review whether tests would detect the fault. Inspect skipped paths, over-mocking, snapshot changes and configuration that silently excludes tests.
4. Prioritize concrete findings by impact with location, triggering input, consequence and evidence. For implementation work, fix in-scope defects, rerun affected checks and review the updated diff. For review-only work, report findings without edits.

Default to a separate self-review and label it accurately. Use `doubt-driven-development` for an independent challenge only with explicit delegation authority and available tooling. Give the reviewer the requirements, scope and raw evidence. A required independent approval remains pending until it actually occurs.
