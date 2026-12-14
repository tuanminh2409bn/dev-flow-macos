# Authentication and authorization

Use `security-and-hardening` for substantive identity, permission or trust-boundary changes. Trace how the project establishes the principal, scopes and tenant across middleware, handlers, workers and storage.

## Verify identity

Use the existing verified session or identity provider. For signed tokens preserve expected issuer, audience, expiry and key policy. For cookie sessions retain the project's CSRF and cookie protections. When changing OAuth or refresh flows verify callback binding, expiry, rotation and revocation according to the provider contract.

## Enforce resource permissions

Derive access from trusted context. Check action, resource ownership, tenant and protected fields server-side. Scope reads, lists, updates, bulk operations, exports and cache keys consistently. Restrict writable fields to those allowed for the caller.

## Protect sensitive data

Keep credentials, tokens, cookies and sensitive data out of logs, fixtures, traces and public errors. Use synthetic identities and isolated test tenants.

## Test allowed and denied paths

Test an allowed caller and relevant denial cases such as missing or expired credentials, insufficient role, another owner's resource or a different tenant. Assert the established error behavior, absence of protected data and absence of unauthorized writes or jobs.
