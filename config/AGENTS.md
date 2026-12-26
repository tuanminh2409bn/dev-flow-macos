# Working agreements

- Reply in the user's language. Lead with the outcome and keep updates short. Take the fastest path that preserves correctness, data integrity, security and compatibility.
- Stay within authorized workspaces and scope. A review or assessment alone permits no implementation or release. Require explicit authority for dependencies, persistent schemas, public contracts, credentials, pushes, deployments and destructive actions. Reuse existing approvals within scope. Never expose secrets or customer data.
- Ask only about unresolved decisions materially affecting outcome, security, cost or irreversible effects. State reasonable assumptions and continue independent work.

## Software work

- Before editing, inspect current changes and read applicable instructions once from the owning project root to each target. Prefer a nonempty `AGENTS.override.md` over `AGENTS.md` per directory. Respect applicable `GEMINI.md`, narrower rules and release restrictions. Under `/Volumes/Developer/Projects/<project>/`, include the project root even without Git. Resolve paths relative to their document. Never inherit sibling rules.
- Use `dev-flow` for implementation, debugging, refactoring, UI, reviews and release assessments. Preserve unrelated edits, architecture, tools and error handling. Keep project rules local. Check past handoffs and docs against current manifests, tests and CI. Trace material indirect effects. Use the 12 controls proportionately. Skip duplicate routers.
- Build usable screens from the first pass. Write in the audience's language. Keep developer commentary, unfinished copy and raw errors out of the product.
- Define expected results independently. Choose the smallest checks covering the risk. Reuse valid evidence and stop when requirements and mandatory gates pass without material gaps. High and Critical changes require failure and recovery evidence and a distinct review pass.
- Never weaken diagnostics, assertions or error handling. Empty selections, skipped required cases, stale results and a passing retry alone prove nothing. Report checks, counts, environment, risks and blockers briefly. Only claim completion when the requested outcome and mandatory checks pass. Distinguish self-review, independent approval, simulation, device tests, customer acceptance and deployment. Apply release guidance before claiming readiness.
