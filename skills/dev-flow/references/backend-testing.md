# Backend verification

Use repository commands and mandatory CI gates. Select additional checks by the failure they can reveal. For bugs reproduce the issue, confirm the intended failure, then rerun after fixing it. Use `test-driven-development` for difficult test boundaries or `debugging-and-error-recovery` for unexplained failures.

## Select evidence by failure mode

| Changed behavior | Evidence |
| --- | --- |
| Pure rule | Unit tests for a valid case, a boundary and rejection with unchanged state |
| Endpoint or contract | Request through routing, middleware and serialization, plus affected client contract tests |
| Database | Integration test on an isolated compatible engine with constraints, commit and rollback assertions |
| Contention | Independent connections or workers coordinated with barriers, then verify durable state and event counts |
| External call or job | Simulate timeout, duplicate delivery or partial failure and verify recovery |
| Startup or wiring | Start the service with test settings, wait for readiness, exercise a representative request or job, shut down and check cleanup |
| Performance-sensitive change | Compare the same workload using [Performance](backend-performance.md) |

## Isolate state and report gaps

Use synthetic fixtures and isolated queues, namespaces or databases. Verify the target before setup and cleanup. Release only resources owned by the test. Avoid timing-dependent sleeps. Record which calls were simulated and which used real services. If a dependency is unavailable, run independent checks and state what remains unverified.
