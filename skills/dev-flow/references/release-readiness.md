# Customer handoff and release evidence

Assess the specific version and customer targets requested. Read applicable acceptance criteria, release policies and required CI jobs. Use `shipping-and-launch` or `ci-cd-and-automation` only for specific gaps in launch planning or authorized pipeline work. A readiness check grants no authority to publish, deploy, change production data or contact a customer.

## Verify the candidate

- Identify the candidate by revision, artifact or build ID and relevant local changes. Reuse passing results for the exact candidate, inputs, environment and target when policy permits. Run only missing, invalidated or explicitly required checks. Do not reuse results across changes that could invalidate them.
- Map supported targets to checks. Consult [platforms](platforms.md) for unresolved platform differences. Include OS and architecture, browser or device, hardware, service versions and upgrade source as relevant. Test the release build or customer package when distribution behavior matters. Record simulator, stub and debug-build limits.
- Verify required static checks, tests, affected regressions and critical user journeys. Include applicable installed upgrades, permissions, data retention and old clients. Check release configuration, secrets, debug flags, diagnostics and health signals without exposing sensitive values.
- For risky data or rollout changes verify recovery on isolated data, including restoration or forward repair if rollback cannot recover writes. Identify post-release checks, warning signals and the decision to stop or recover. Distinguish a documented recovery plan from a successful rehearsal.
- Record required customer acceptance or independent approval only from actual evidence. Separate engineering checks from any pending sign-off.

## Make the decision auditable

Summarize only relevant rows. For each required condition report the candidate and target, command or action, observed result and remaining gap. Use actual counts when available. Redact secrets, private data and sensitive command arguments.

| Status | Evidence |
| --- | --- |
| Verified | The relevant check ran successfully on the stated candidate and target |
| Failed | Observed behavior violated the criterion or a required check failed |
| Unverified | Missing target, skipped or inconclusive test, stale result, unresolved intermittent result or pending approval |
| Not applicable | The requirement is outside the agreed scope, with a reason |

Only report readiness for the named scope when all applicable mandatory conditions are verified and material findings resolved. Missing evidence is never a reason to mark something not applicable. A required failed or unverified item blocks that claim. Explain the exact gap and finish any other authorized checks. Report deployment separately, only with actual deployment evidence.
