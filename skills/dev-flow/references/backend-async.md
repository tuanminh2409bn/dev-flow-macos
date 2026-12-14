# Cache, workers and streams

Identify the actual delivery, ordering, timeout and persistence guarantees before changing behavior.

## Cache

Check key scope by tenant, permissions, query and version. Define acceptable staleness, expiry and invalidation after commit. Test miss, hit, update and cache outage. Preserve the authoritative store's capacity and permission checks on fallback.

## Queues and jobs

For RabbitMQ, Kafka, BullMQ, Celery or similar, locate the acknowledgement or offset commit relative to durable effects. Test redelivery after a worker stops between those steps. Preserve deduplication, ordering and failed-message handling. Acknowledge only after required work or a durable handoff.

## External calls

Bound timeouts and retry attempts within the caller's deadline. Retry transient failures only when replay is safe. Respect backoff, jitter and upstream retry hints. Avoid multiplying retries across layers. Resolve uncertain write outcomes before replay.

## Schedules

Check time zone, missed runs and overlapping executions across replicas. Test restart and duplicate invocation for the same period.

## WebSocket and SSE

Check subscription permissions, reconnect and resume semantics, bounded buffers, slow consumers and cleanup on disconnect or shutdown.
