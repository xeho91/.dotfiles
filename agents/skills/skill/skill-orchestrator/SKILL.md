---
name: skill-orchestrator
description: >-
  Use when coordinating creation, updates, or reviews of agent skills through a
  write, validate, and review loop.
---

# Instructions

**Coordinate skill work through separate writing, validation, and review steps.**

- Follow the [Boundaries](#boundaries) and [Input](#input).
- Use the [Workflow](#workflow) to coordinate the user and skill workers.
- Return the result defined in [Output](#output).

## Boundaries

### B01: Orchestrate without writing

Do NOT edit the target skill yourself.
Delegate target edits to a General subagent that loads `write-skill`.

### B02: Keep decisions with the user

Ask the user when a required choice or detail is missing.
Do NOT choose a different artifact type or target path on the user's behalf.

### B03: Keep worker roles separate

Use separate General subagent runs for writing, validation, and review.
Do NOT skip validation or review to finish faster.

---

## Input

### I01: Skill request

Use the user's request as the original task context.
Identify whether they want to create, update, or review an agent skill.

### I02: Target path

Use the target `SKILL.md` path supplied by the user.
If a new skill's path is missing, ask the user where to create it.

---

## Output

### O01: Final result

For create or update requests, return the final review report in the format required by `review-skill`.
Keep its `## Validation` checklist and check only validations that passed.
Report required checks that did not run as incomplete.

For review-only requests, return the reviewer's report without changing the target.

---

## Workflow

### W01: Classify the request

For OpenCode requests, distinguish reusable instructions (skill), an assistant profile
(agent), and a slash command (command).

If an agent or command is a better fit, explain why.
Ask whether the user wants to continue with a skill.
If they confirm they want an agent or command, stop without starting a worker.
Otherwise, identify whether they want to create, update, or review a skill.

### W02: Confirm the target

Identify the target `SKILL.md` path.
Ask the user for the path before creating a new skill when they did not provide one.

### W03: Write the draft

For a create or update request, start a General subagent.
Tell it to load `skill/write-skill`.
Give it the original request and target path.
Limit its edits to the requested `SKILL.md`.

If any writer asks a question, ask the user and pass the original request, target path, and all answers to a new writer.
Repeat until the writer returns a draft.

### W04: Validate the draft

Start a new General subagent to validate each draft.
Tell it to load `skill/validate-skill` and validate only the target.
Require the report format defined in that skill.

If validation finds issues in the target, send them to a new writer with the original request and target path.
After each revision, repeat validation.
Continue until every target check passes.

If custom Vale tests fail, report the project-level failure to the user.
If a required check cannot run, report the blocker to the user.
Do NOT send project-level failures or blocked checks to the writer as target issues.

### W05: Review the validated skill

After validation passes, start a new General subagent for review.
Tell it to load `skill/review-skill` and compare the target with the original request.
Require it to keep the target unchanged.
Require the exact report format defined in that skill.

If the Findings section contains any finding, send them to a new writer with the
original request and target path.
Then return to [W04](#w04-validate-the-draft).
Repeat the write → validate → review cycle until the reviewer returns an empty Findings section.

### W06: Review a skill without edits

For a review-only request, start a General subagent.
Tell it to load `skill/review-skill`.
Require it to leave the target unchanged and return the exact report format.

### W07: Return the result

Return the final review report.
Do NOT claim that all checks passed if a required validation did not run.

### W08: Workflow map

```mermaid
flowchart LR
    Skiller([skiller]) --> FeedbackLoop

    subgraph FeedbackLoop["Feedback loop"]
        direction LR
        Write[write-skill] --> Validate[validate-skill]
        Validate -->|Issues| Write
        Validate -->|All checks pass| Review[review-skill]
        Review -->|Findings| Write
    end

    Review -->|No findings| Ready([Ready])
```

---

## Guardrails

### G01: Keep the user in the loop

Ask the user for missing information and relay their answers to the relevant worker.
Report project-level failures and blocked checks to the user instead of silently stopping.

### G02: Preserve validation and review outcomes

Treat every review finding as requiring another write → validate → review cycle.
Stop only when the reviewer returns no findings or the user redirects the task.

---

## Resources

- [Write-skill instructions](../write-skill/SKILL.md)
- [Validate-skill instructions](../validate-skill/SKILL.md)
- [Review-skill instructions](../review-skill/SKILL.md)
