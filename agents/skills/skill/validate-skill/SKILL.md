---
name: validate-skill
description: >-
  Use when validating an agent skill with the repository's Vale rules and skill checker CLI.
---

# Instructions

**Return a clear status for each required check: pass, fail, or blocked.**

- Follow the [Boundaries](#boundaries) and [Input](#input).
- Run the checks in [Workflow](#workflow) using the commands in [Tooling](#tooling).
- Return the report defined in [Output](#output).

## Boundaries

### B01: Validate without editing

Do NOT edit the target skill or review its quality.
Report mechanical check results so the skill author can make any needed changes.

### B02: Separate skill and project failures

Treat target-specific diagnostics as validation failures.
Do NOT send project-level failures or blocked checks back to the skill author as content issues.
Report project-level failures to the caller.
Report environment problems as blocked checks.

---

## Input

### I01: Target skill

Validate one existing `SKILL.md` file.
If the target path is missing, ask the caller for it with the built-in `question` tool.

---

## Output

### O01: Validation report

Return these results:

```md
## Validation

- Custom Vale tests: PASS | FAIL | BLOCKED
- Target Vale: PASS | FAIL | BLOCKED
- Description: PASS | FAIL | BLOCKED
- Size: PASS | FAIL | BLOCKED

## Issues

- <check output that needs a skill change>
```

Use `None.` under Issues when no target-specific check failed.
Include concise diagnostics for failed or blocked checks.
Do NOT mark a check as passed unless its command ran successfully and met its pass criteria.

---

## Workflow

### W01: Run every check

Run all four checks, even when an earlier check fails.
Use the target's absolute path for Vale and the skill checker CLI.

### W02: Classify results

- `Custom Vale tests` pass when the custom-rule test command exits successfully.
- `Target Vale` passes when it completes without error-level alerts for the target.
  Report warnings and suggestions, but do not treat them as failures.
- `Description` passes only when the checker reports `description: pass`.
- `Size` passes only when the checker reports `size: pass`.
- Mark a check `BLOCKED` when it cannot run or returns empty output.

### W03: Hand off

If Vale reports target errors or either skill checker reports `fail`, list the
diagnostics and return the target to its author.
If the custom Vale tests fail, report a project-level failure and do NOT return the target to its author.
If the environment prevents a check from running, report which check it prevented.
Report that the target is ready for review only when every required check passes.

---

## Tooling

- **Custom Vale tests**
  From the repository root, run `vale test --coverage tools/vale/styles`.

- **Vale on the target**
  Run `vale --output=line <absolute-path-to-SKILL.md>` with `tools/vale` as the
  working directory so Vale loads the repository configuration.

- **Agent-instructions CLI**
  From `clis/agent-instructions-cli`, run:
  `pnpm run check check-description <absolute-path-to-SKILL.md>`
  and
  `pnpm run check check-body <absolute-path-to-SKILL.md>`.
