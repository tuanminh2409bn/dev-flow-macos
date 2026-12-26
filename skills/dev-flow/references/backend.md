# Backend services

Trace one affected path from entry point through validation, caller identity, business rules and storage to the response or event. Check the nearest equivalent handler and its tests. Keep the project's existing layers, error model and dependency wiring. Follow material indirect effects, including jobs and events, even when signatures are unchanged.

State the observable outcome and what must remain true on failure. For example, a rejected order must leave stock unchanged. For a review, inspect evidence and report findings without modifying code.

## Choose by changed behavior

Read only the matching guidance. Combine topics when risks overlap. Skip topics already covered in the same task.

| Change | Guidance |
| --- | --- |
| HTTP, RPC, webhook or response compatibility | [API](backend-api.md) |
| Identity, access, tenant separation or sensitive input | [Access control](backend-security.md) |
| State transitions, money, inventory or concurrent writes | [Business rules](backend-business-logic.md) |
| Query, transaction, schema, migration or generated client | [Data and contracts](data-and-contracts.md) |
| Cache, queue, scheduled work, streams or remote retries | [Async processing](backend-async.md) |
| Choosing tests for changed behavior or reproducing a failure | [Testing](backend-testing.md) |
| Latency, throughput, memory or saturation | [Performance](backend-performance.md) |
| Logs, metrics, tracing or health probes | [Observability](backend-observability.md) |
| Containers, CI, shutdown or target architecture | [Platforms](platforms.md) |

Prefer project scripts, local tools and isolated test services. Check the resolved environment before mutating data or sending events. Keep external calls in approved sandboxes or use existing fakes. Use [specialists](specialists.md) only for unresolved decisions.

Choose checks that cover affected boundaries and required gates without duplicating evidence. For service wiring changes, boot the local service or worker and exercise the affected path. Report observed results, persistent effects and any untested dependencies separately.
