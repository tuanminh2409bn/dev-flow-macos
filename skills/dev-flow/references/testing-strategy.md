# Test strategy and test quality

Choose checks by the defect they could detect. Derive commands, filters, fixtures and gates from the repository. Use existing test tools and isolated data. Capture the relevant baseline before edits if failures or environment drift could obscure the result.

## Establish the expected result independently

1. Derive expected values from approved examples, explicit rules, known reference data or independent calculations. Avoid reproducing the production algorithm in test code. For a behavior-preserving refactor, characterize the existing behavior before changing it.
2. For a bug or important new rule, exercise the intended condition before the fix where feasible. Use a reliable existing reproduction or explain limits if blocked. Confirm the failure comes from the disputed outcome rather than missing setup, imports or connectivity. Then rerun the same check after implementation. Keep regression tests when supported.
3. Select representative partitions and boundaries. Include just below, at and above a limit, invalid or absent values, rounding ties, time cutoffs, role changes or state transitions where relevant. For broad input spaces consider deterministic property tests with existing tools. Retain the failing example or seed.
4. Check externally visible results and durable side effects. For a denial assert any protected state is unchanged. For a retry check the count of persisted operations. Await asynchronous assertions and verify completion.

## Choose the right boundary

| Risk | Evidence |
| --- | --- |
| Local rule or parser | Focused deterministic examples, including counterexamples |
| Storage, serialization or permissions | Real affected interface in isolation, including rejection and rollback where relevant |
| Shared API, library or component | Producer and affected consumer tests, including supported older contracts |
| Customer workflow across layers | Exercise the critical path from user action to final state, then reload or read back independently |
| Packaging, OS or device behavior | Run the relevant artifact on a supported target and identify any emulated dependencies |

For a changed critical customer journey exercise the integrated path including a representative failure. For example, trace an order from entry through stock and invoice to the persisted report. A stub can isolate a branch but cannot establish real service, device or database behavior. Record where the test stopped. For workers or services see [backend checks](backend-testing.md).

## Regression and credibility

- Cover the changed behavior, relevant regressions and affected consumers together when possible. Reuse matching evidence. Expand to the full relevant suite when coupling is broad, impact is uncertain or policy requires it. Include neighboring flows where the changed path can affect them.
- Confirm the intended cases were selected and executed. Inspect exit status, collected, passed, failed, skipped, disabled, expected failures and retries where available. For example, a runner can print `OK` after discovering zero tests. A filter matching zero cases, a stale report or a skipped required scenario leaves that claim unverified.
- Challenge critical assertions with a known counterexample or pre-fix run. Where justified, use existing mutation tools in an isolated copy. Never mutate the user's working tree for a negative control. Investigate tests that survive a relevant defect.
- Investigate intermittent failures. Preserve the first failure and report inconsistent results. A successful retry alone cannot clear them. Review snapshot changes against the approved behavior and keep diagnostics intact.
