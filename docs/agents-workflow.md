# AGENTS.md workflow

The installer ships [global working agreements](../config/AGENTS.md) and the [dev-flow skill](../skills/dev-flow/SKILL.md). Existing custom guidance stays in place. Review the proposed file printed by the installer and merge the applicable changes. Keep the project and module examples below in their own repositories. The installer never modifies those repositories.

## Decide which rules apply

1. Start in the intended workspace. Check the active global file and any nonempty `AGENTS.override.md` before editing a lower-priority file.
2. Follow the owning project's instructions down to the target module. The default Mac layout uses `/Volumes/Developer/Projects/<project>/`. Adapt this example in your own global file if the layout differs.
3. For a module that may be opened without a Git root, add a relative link to the parent instructions and explicitly read them. Confirm the path from the module directory. Keep generated framework sections intact.
4. Keep handoff history and operational evidence in dated documents. Verify fresh state before acting on an old record. Never copy customer data, credentials or private deployment settings into a reusable template.

## Project example

Adapt the following example to commands verified in the actual workspace. Remove inapplicable guidance. A repository without an automated suite needs explicit evidence for the affected path.

```markdown
# Project instructions

Use dev-flow. Read the affected manifest, local changes and applicable CI jobs first.
Keep domain logic in its existing layer. Preserve supported clients and stored data.

## Business rules

- Document what must still hold after the change, including a rejected request.
- For a reservation with no backorders, the last unit can be allocated once.
  Replaying a committed request must preserve the original result.

## Checks and handoff

- Run the closest regression first, then affected integration and consumer checks.
- For the reservation example, race two requests against one unit in a test store.
  Verify one durable reservation and zero remaining units after reopening.
- Record the actual command, version, target, result and any missing evidence.
  A release decision applies only to the verified build and supported targets.
```

## Module example

For a service located two levels below the root, place a short local agreement in its directory.

```markdown
# Service instructions

Read [project rules](../../AGENTS.md) first, even when this module is opened alone.
Run checks from the service directory unless the project specifies otherwise.
Verify access for the owner and denial for another account. A denied request
must leave stored data and outgoing jobs unchanged. Use isolated fixtures.
```

## Twelve quality controls

| Stage | Checks | Reference |
| --- | --- | --- |
| Before coding | 1. Validate requirements. 2. Trace downstream impact. 3. Establish independent expected results. 4. Handle invalid input and partial failure. | [Correctness](../skills/dev-flow/references/quality.md) |
| Implementation | 5. Reproduce the defect with a failing test where feasible. 6. Check boundaries. 7. Exercise integrated workflows. 8. Recheck existing behavior. | [Testing](../skills/dev-flow/references/testing-strategy.md) |
| Review | 9. Review the final diff separately for High and Critical work. 10. Verify recovery from credible failures. | [Review and recovery](../skills/dev-flow/references/review-recovery.md) |
| Handoff | 11. Verify release criteria for the named target. 12. Tie completion to observed results and disclose gaps. | [Readiness](../skills/dev-flow/references/release-readiness.md) |

Distinguish self-review from independent approval. A skipped required test, a placeholder assertion or a successful command that selected zero tests leaves the corresponding behavior unverified.

## Check discovery in Codex

Open a fresh session from both the project root and a frequently opened subdirectory. Ask which instruction files apply and which checks would be required for a representative change. With a CLI that supports `codex debug prompt-input`, inspect the result locally for the relevant guidance. Keep the raw output private. A visible link to parent instructions does not prove the parent content was loaded automatically.
