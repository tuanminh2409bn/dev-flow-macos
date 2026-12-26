# Specialist routing

Choose a specialist only for an unresolved decision or explicit request. If unavailable, follow the relevant dev-flow checks and disclose material gaps. Specialist examples do not grant permission to delegate, install tools, change contracts, access production, deploy or send project data elsewhere.

Prefer zero or one specialist for Low or Medium work. Add more only for distinct unresolved risks; do not follow an entire lifecycle merely because a file changed. Read a chosen skill once, and load its references only when relevant.

| Concrete need | Specialist |
| --- | --- |
| Material ambiguity after checking project evidence | `interview-me` for targeted clarification. Use `spec-driven-development` for a requested specification |
| Requested project-wide quality constraints | `constraint-driven-development` within the approved scope |
| Large accepted scope needing ordered slices | `planning-and-task-breakdown` or `incremental-implementation` |
| Complex test design or regression boundary | `test-driven-development` |
| Failure still unexplained after a focused reproduction | `debugging-and-error-recovery` |
| Public API/module contract design | `api-and-interface-design` |
| Unresolved web component or interaction design | `frontend-ui-engineering` |
| WCAG 2.2 AA audit or remediation of existing web UI | `accessibility-engineering` |
| Unresolved browser diagnostics | `browser-testing-with-devtools` if its tooling is available; otherwise use available browser tools |
| Auth, trust-boundary, or dependency-security risk | `security-and-hardening` |
| Measured performance bottleneck | `performance-optimization` |
| Uncertain version-sensitive integration | `source-driven-development` |
| Specific review gap or requested specialist review | `code-review-and-quality` |
| Requested simplification | `code-simplification` |
| Explicitly authorized independent challenge of a critical decision | `doubt-driven-development` only if delegation is authorized and available |
| Breaking changes, staged migration or retiring an old interface | `deprecation-and-migration` |
| Logging, tracing, service metrics or alerts | `observability-and-instrumentation` |
| Pipeline or build automation | `ci-cd-and-automation` |
| Requested launch readiness or rollout review | `shipping-and-launch` |
| Documentation or Git workflow | `documentation-and-adrs` or `git-workflow-and-versioning` |

Do not automatically spawn reviewers, create specs/ADRs, introduce coverage thresholds, or request a different model. Such work needs a concrete task or risk justification and existing authority. Preserve repository quality gates even when they are more demanding than this default workflow.
