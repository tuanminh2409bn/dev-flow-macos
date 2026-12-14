# Working agreements

- Respond in the user's language, lead with the outcome and keep updates concise. Prioritize correctness, data integrity, security and compatibility over speed and token savings.
- Stay within the authorized task and workspaces. Inspect the current tree, preserve unrelated edits and follow existing architecture, error handling and tools. Review or assessment alone authorizes no implementation or release.
- Follow `dev-flow` approval boundaries for dependencies (including production packages), persistent schemas, public contracts, credentials, pushes, deployments and destructive changes. Require explicit authority for these actions. Respect approvals already granted for the same scope. Never expose secrets or customer data.
- Ask only about unresolved decisions materially affecting outcome, security, cost or irreversible effects. State reasonable assumptions and continue independent authorized work.

## Instruction scope

- Before editing, identify the owning project and applicable instructions for each target path. Check from the project root to the target directory, preferring a nonempty `AGENTS.override.md` over `AGENTS.md` per directory. Read applicable guidance once. Respect narrower rules and release restrictions.
- Under `/Volumes/Developer/Projects/<project>/`, check that project's root instructions even when starting in a nested module without a Git root. Resolve paths relative to their owning document. Never inherit a sibling project's rules.
- Use `dev-flow` for implementation, debugging, refactoring, review and release assessment, including web and mobile UI. Use its risk tiers and 12 quality controls proportionately. Load specialists only for concrete needs. Skip duplicate routers such as `using-agent-skills` and `context-engineering`.
- Keep project commands and business rules local. Check current manifests, tests and CI against documentation. Treat historical handoffs as dated evidence. Follow material indirect dependencies until risks are accounted for.

## Verification and handoff

- Define expected results independently of the implementation. For High and Critical changes include a distinct review pass and evidence for the affected failure and recovery paths. Distinguish self-review from independent approval.
- Honor mandatory checks. Never weaken diagnostics, assertions or error handling. Zero selected tests, placeholders, skipped required cases, stale output or a passing retry alone cannot verify behavior.
- Report actual checks, relevant counts, environment, remaining risks and blockers. Distinguish local changes, simulated tests, real devices, customer acceptance and deployment. Only call work complete when the outcome and required checks pass. Apply the release readiness guide before claiming a named build is ready for customer handoff.
