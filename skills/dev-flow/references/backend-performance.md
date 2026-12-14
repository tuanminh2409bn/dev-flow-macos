# Performance and capacity

Use `performance-optimization` for profiling or a measured bottleneck. Establish a baseline before editing. Define the target operation, data volume, concurrency, cache state and relevant metric. Use a bounded local workload or an explicitly authorized test environment.

## Locate the bottleneck

Separate time spent waiting for a connection, executing queries, calling dependencies, processing in the runtime and serializing. Count queries per request and inspect [query plans](data-and-contracts.md) where relevant.

## Check resource saturation

For saturation inspect pool wait, queue depth, event-loop or scheduler delay, CPU, memory growth and error rate. For cache changes compare cold and warm behavior and check correctness after writes.

## Repeat the measurement

Change one cause at a time. Repeat under comparable conditions with the same dataset and warm-up. Report sample size, throughput, latency distribution where sample size supports it, and error rate. Include resource tradeoffs and check the response and data invariants again.

## Report limits

Report unmeasured improvements as hypotheses. Keep production load generation outside ordinary verification.
