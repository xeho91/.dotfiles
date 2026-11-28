---
name: write-plan
description: >-
  Use when creating, revising, approving, or executing a saved plan in `.plan/`.
  Define the plan format, metadata, status lifecycle, and Build handoff.
---

# Write Plan

Use this skill to create and maintain plans that remain useful across sessions.
The plan records decisions and context. OpenCode's task tracker records work
tasks for the active Build session.

## Find the Plan

1. Use the plan path from the conversation when the user provides one.
2. Otherwise, search `.plan/` in the current working directory.
3. If more than one plan could match, ask the user which plan to update.
4. Do not overwrite or rename an unrelated plan.

## Create or Revise a Plan

1. Keep the plan within the user's requested scope.
2. Inspect only relevant project context.
3. Separate verified facts from assumptions.
4. Ask the user when missing information could change the plan.
5. Save each plan as
   `.plan/YYYY-MM-DDTHH-mm±HHmm-<short-slug>.md`.
6. Before creating a new plan, inspect `.plan/` once for a path collision.
7. If the path exists, choose the lowest unused numeric suffix, starting at
   `-2`. If the base path exists and `-2` is free, use
   `.plan/YYYY-MM-DDTHH-mm±HHmm-<short-slug>-2.md`.
8. Never overwrite an existing file when creating a new plan.
9. If you cannot inspect `.plan/`, stop and tell the user. Do not write before
   you check that the path is free.
10. Update the identified file when the user revises that plan.
11. Do not add a task checklist. Build creates session tasks from the plan and
    current project context.

Use the exact local time, numeric UTC offset, and IANA timezone from trusted
session context. If any value is unavailable, ask the user. Do not guess.
Use `HH-mm` and `±HHmm` in filenames to avoid colons in paths.

Use this frontmatter:

```yaml
---
title: "<short plan title>"
status: draft
created: "YYYY-MM-DDTHH:mm±HH:mm[Area/Location]"
updated: "YYYY-MM-DDTHH:mm±HH:mm[Area/Location]"
tickets: []
pull_requests: []
generated_by:
  tool: OpenCode
  agent: "<agent-id>"
  model: "<provider>/<model>#<effort>"
---
```

- Keep the original `created` timestamp and `generated_by` values when
  revising.
- Record the exact model selector, including `#<effort>` when known.
- Omit `model` when you cannot identify it. Do not guess.
- Set `updated` to the current local timestamp after each plan change.
- Keep `tickets` empty until the user agrees with the plan.
- Add ticket IDs or links after agreement.
- Add pull request IDs or links when those pull requests exist.
- Keep either list empty when it has no references.

Use all these headings. Write `None` when a section has no content.

```markdown
# <short plan title>

## Scope

### Goal

### Boundaries

#### Includes

#### Excludes

### Constraints

### Success criteria

### Assumptions

### Scope decisions

### Scope questions

## Current state

## Proposed approach

### Design decisions

### Alternatives and trade-offs

### Dependencies

### Design questions

## Risks

## Verification
```

Write each section as follows:

- **Goal.** State the outcome the work should produce.
- **Boundaries.** Use Includes and Excludes to state what the work covers.
- **Constraints.** List conditions that the solution must satisfy.
- **Success criteria.** State observable conditions that show the goal is met.
- **Assumptions.** Record unverified premises that could affect the scope.
- **Scope decisions.** Record confirmed choices that set the goal or boundaries.
- **Scope questions.** List unresolved questions that could change the goal,
  boundaries, constraints, or success criteria.
- **Current state.** Record verified facts and useful project paths.
- **Design decisions.** Record confirmed choices about how to meet the scope.
- **Alternatives and trade-offs.** Explain realistic options and why the plan
  recommends one.
- **Dependencies.** List systems, decisions, or other work that the approach
  depends on.
- **Design questions.** List unresolved choices about the approach. Do not put
  a question here if its answer could change the approved scope.
- **Risks.** State likely problems, impact, and ways to reduce risk.
- **Verification.** State how to show that the work is complete.

Keep the plan concise. Remove options the user rejected. Do not add coding
steps or a task checklist.

## Status Lifecycle

Use only these status values:

| Status | Set it when |
| --- | --- |
| `draft` | The plan is new or its scope is under discussion. |
| `scoped` | Scope review passes, no scope questions remain, and the user approves the scope. |
| `ready` | The approach is defined, no design questions remain, and the user approves the full plan. |
| `in-progress` | Build starts work from the approved plan. |
| `done` | The work is complete and required checks pass. Terminal. |
| `dropped` | The user cancels the plan. Terminal. |

Apply these rules:

1. Start each new plan as `draft`.
2. Finish scope definition in `draft`. Use `review-plan-scope` to check the
   goal, boundaries, constraints, success criteria, assumptions, and scope
   questions.
3. If scope review finds gaps, revise the scope or ask the user questions.
   Keep the status `draft`.
4. After scope review passes, ask the user to approve the scope. Set `scoped`
   only after explicit approval. Do not infer approval from silence.
5. After scope approval, run `define-plan-approach` while the plan is `scoped`.
   It records the approach and does not change plan status.
6. If the approach requires a scope change, return to scope revision and
   review. Set `draft` and get explicit scope approval before defining the
   approach again.
7. Resolve design questions and ask the user to approve the complete plan.
   Set `ready` only after explicit approval of the current version.
8. Before Build changes project files, set the status to `in-progress`.
9. Set `done` only after the required checks pass.
10. If a check fails or remains incomplete, keep `in-progress` and record the
   blocker.
11. Set `dropped` only when the user cancels the plan.
12. Treat `done` and `dropped` as terminal. Never change either status.
13. For follow-up work, create a new plan and link the terminal plan in
   `Current state`.
14. If an update changes the goal, boundaries, constraints, or success
   criteria, set the status to `draft`. Review scope again and get explicit
   scope approval before defining or approving the approach.
15. If an update changes a major design decision but does not change scope,
   set the status to `scoped`. Get explicit approval of the full plan before
   Build resumes.
16. Keep `in-progress` for coding details that stay within the approved scope
   and design. Update the plan and tell the user. Do not ask for approval
   again.
17. Leave the status unchanged for spelling fixes and other minor edits.

## Build Handoff

When Build starts work from a `ready` plan:

1. Read the plan and check its status.
2. Attempt to set the status to `in-progress` once before changing project
   files.
3. If OpenCode blocks the update or it fails, pause. Do not edit project files
   or retry the update yet.
4. After a failed update, read the plan if you can. If its status is
   `in-progress`, continue. If not, report its current status. If you cannot
   read it, say so. Tell the user Build needs `in-progress`, then wait.
5. Do not retry until the user changes the permission or status. After that,
   read the plan again and check that its status is `in-progress`.
6. Create tasks in OpenCode's built-in task tracker. Use the plan and current
   project context.
7. Do not copy the task list into the plan.
8. Run the required checks after coding.
9. Set the status to `done` only when those checks pass.

If the plan is `draft`, finish scope definition, review, and approval first.
If the plan is `scoped`, run `define-plan-approach` and get full plan approval
first.
Do not change project files from either status.
Do not execute work from a `dropped` or `done` plan.
Create a new plan for follow-up work and link the terminal plan in its
`Current state` section.

Preserve decisions, assumptions, and references that remain valid. Update
affected sections when requirements change. Report the plan path and status
after each lifecycle change. For other plan updates, report permission blocks
and do not claim that the plan changed. Follow the status-update stop rule
above when Build starts work.

This skill guides agent behavior. It does not block invalid status changes.
