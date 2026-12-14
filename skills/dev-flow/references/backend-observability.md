# Service observability

Use `observability-and-instrumentation` for changes to logging, traces, metrics or alerts. Start with the operational question and existing project instrumentation.

## Correlate requests and jobs

Propagate the established request or trace context across HTTP, RPC and asynchronous handoffs. Include operation, outcome, duration and relevant retry count in structured events. Record failures once at the boundary that can explain them.

## Limit exposure and cardinality

Use bounded metric labels such as route templates and outcome classes. Keep per-request identifiers in logs or traces. Exclude secrets, raw payloads, session values and sensitive personal data from all telemetry.

## Choose signals and probes

Select signals relevant to the symptom, such as request errors, latency, worker lag or pool exhaustion. Preserve the distinction between liveness and readiness. A temporary dependency outage should not trigger a restart loop.

## Verify a controlled failure

With local capture or a test exporter, exercise success and a controlled failure. Verify correlation, redaction, expected metric changes and probe transitions where affected. Avoid sending test telemetry to production.
