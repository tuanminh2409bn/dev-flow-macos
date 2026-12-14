# Database Schemas, Migrations, and API Contracts

Use when changes touch database access, SQL migrations, ORM schemas (`schema.prisma`, Drizzle, Alembic, Flyway, Liquibase, ActiveRecord, Eloquent, Ecto, EF Core), or cross-service IDL contracts (OpenAPI, Protobuf `*.proto`, GraphQL `*.graphql`).

## Discover narrowly

Read the affected query and schema source of truth. Inspect the latest migrations, codegen and direct consumers when affected. Ignore historical migration snapshots and generated client bodies except to confirm diff expectations.

Never hand-edit generated ORM clients, OpenAPI SDKs, Protobuf stubs (`*.pb.*`), or GraphQL codegen output; edit the source schema and run the repository's generator.

## Queries, connections and contention

- Identify the engine, driver, data volume, tenant boundary, relationships and uniqueness rules. Check actual filters, joins, sorting and pagination against indexes. Bound result sets and compare query counts across different page sizes to detect N+1 behavior.
- For PostgreSQL, MySQL or document stores use the engine's supported plan inspection on representative test data. Check scans, estimated rows, sort costs and index selectivity. Execution-based analysis can run writes. Use isolated fixtures and inspect side effects first.
- Trace pool acquisition and release on success, cancellation and failure. Check per-process limits against replica count and database capacity before changing pool size. Keep transactions short, acquire locks consistently and retry only known retryable failures with bounded, replay-safe transaction logic.
- For schema evolution check existing rows, nullability, constraints, backfill cost and compatibility with old and new application versions. For risky authorized migrations identify a recovery path and verify restore or forward repair on an isolated copy where applicable.

## Migration and database safety

- Treat committed/applied migrations as append-only history. Create a new migration instead of rewriting existing ones unless explicitly editing an unmerged local draft.
- Design backward-compatible (expand-and-contract) migrations for shared or production databases:
  - Avoid dropping or renaming live columns/tables in the same release that application code still reads them.
  - Avoid adding `NOT NULL` columns without a safe default or two-step backfill on populated tables.
  - Consider index creation locks (`CONCURRENTLY` in PostgreSQL where transactional rules allow) and foreign-key indexing.
- Preserve transaction boundaries, isolation assumptions, idempotency keys, and explicit `down`/rollback safety where the framework expects reversible migrations.
- Parameterize every query; never interpolate untrusted strings into raw SQL.

## API and wire contract compatibility

- **OpenAPI / REST / Webhooks:** Preserve existing route paths, HTTP methods, status codes, required request fields, response field types/nullability, pagination envelopes, and error codes unless a versioned or approved breaking change is requested.
- **Protobuf / gRPC:** Never reuse or renumber field tags, change wire types, or delete active fields without reserving the tag and field name (`reserved`).
- **GraphQL:** Prefer additive schema evolution (`@deprecated` before removal); guard resolver N+1 queries (DataLoader/batching) and authorization checks per field/mutation.

## Verification ladder

Select steps for the changed boundary. For query-only changes run focused database tests and inspect plans when relevant. Verify the target is isolated before migration or rollback.

1. Validate schema or IDL syntax (`prisma validate`, `buf lint`, `buf breaking`, OpenAPI/GraphQL schema linter).
2. Run code generation and verify that generated types/clients compile cleanly with no unintended drift.
3. Apply the migration against an isolated local or test database (verify `up`, schema state, and `down`/re-apply when supported).
4. Run repository/DAO queries, serialization tests, and affected producer/consumer contract tests.
