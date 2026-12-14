# API behavior

## Read the contract

- Read the public contract, one real caller and the established error mapper. For new interfaces or compatibility decisions use `api-and-interface-design` when useful. For IDL or generated code follow [Data and contracts](data-and-contracts.md).
- Map each outcome to the existing status or RPC code, response shape, headers and side effects. Preserve missing versus null fields, serialization, pagination and client retry semantics. Identify impacted consumers before any approved breaking change.

## Handle the request

- Validate path, query, body and content type using existing schemas. Bound payloads and page sizes. Allow only supported filters and sort keys. Use deterministic ordering with a stable tie-breaker for pagination.
- Check identity and resource permissions before returning or changing protected data. For webhooks use the provider's verification rules on the required representation before processing. Test duplicate delivery and the point at which success is acknowledged.
- Follow existing quotas and retry signals where applicable. Propagate deadlines and cancellation to downstream calls. Map dependency failures without exposing internal errors.

## Verify responses and side effects

- Exercise a valid request through actual middleware and serialization. Check malformed input, denied access and relevant conflict or timeout behavior. Assert response and stored effects. Update existing API documentation and contract tests when the approved behavior changes.
