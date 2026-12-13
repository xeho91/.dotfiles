---
name: write-skill
description: >-
  Use when creating or updating an agent skill's `SKILL.md`.
  Define its purpose, triggers, workflow, or instructions.
---

# Instructions

Provide reusable, task-specific expertise and instructions to load for one narrowly scoped task.
The goal is **expert guidance on the narrowest subject** that still meets the task's needs.

Build the skill by following these instructions:

- Define scope and limits in [Boundaries](#boundaries).
- Gather request context and source material in [Input](#input).
- Use the template and state expected results in [Output](#output).
- Follow the drafting and handoff steps in [Workflow](#workflow).
- Preserve expertise and scope by following [Guardrails](#guardrails).
- Consult supporting guidance in [Resources](#resources).

## Boundaries

### B01: Edit one skill file

- Create or update only the requested skill's `SKILL.md`.
- Do NOT create evaluation files or supporting files.

### B02: Return a missing location

- If the target location is missing,
  return one focused question for the caller to ask with the built-in `question` tool.
- Do NOT choose a project-local or global path.

### B03: Do NOT review

Do NOT review the target skill.

---

## Input

### I01: Task request

- Use the request and its context to define the change.
- Identify whether the task is to create a new skill or update one.

### I02: Existing skill

When updating a skill,
read its current `SKILL.md`
and preserve unrelated content.

### I03: Expertise and source material

- Use expertise, examples, or project guidance supplied for the task.
- Use other supplied sources when they apply.

### I04: Missing information

- If missing details could change the purpose, scope, or workflow,
  return one focused question to the caller.
- Do NOT ask the requester directly.

---

## Output

### O01: Outcome message

- Report the result.
- For a successful edit,
  identify the changed file.
- If no file changes,
  return the focused question, state that no change needed,
  or explain why the request is out of scope.

### O02: Skill structure

- The resulting `SKILL.md` includes all required sections in the order shown in [TEMPLATE.md](reference/TEMPLATE.md).
- Optional sections appear only when they apply and in the order shown.
- No placeholders or `<!-- Optional -->` comments remain.

---

## Workflow

### W01: Define the skill's purpose and scope

- Identify its task, intended users, triggers, inputs, and expected outputs.
- Keep it focused on one coherent area of expertise.

### W02: Confirm the assigned task

- If the assigned task is not to create or update an agent skill,
  tell the caller that it is out of scope and stop.
- Do NOT select another artifact or negotiate a scope change.

### W03: Read relevant guidance

- Use the [best-practices guide][best-practices].
- Ground the skill in supplied expertise, examples, or project guidance.
- Do NOT fill information gaps with generic advice.

### W04: Draft the skill

Use [TEMPLATE.md](reference/TEMPLATE.md) for structure
and [TEMPLATE_GUIDE.md](reference/TEMPLATE_GUIDE.md) for section content.

### W05: Check the draft against the standards

Apply every relevant standard in [STANDARDS.md](reference/STANDARDS.md).

Run both deterministic checks from the
[agent-instructions-cli directory](../../../../clis/agent-instructions-cli/):

- `pnpm run check check-description <path-to-SKILL.md>`
- `pnpm run check check-body <path-to-SKILL.md>`

The body check excludes frontmatter.
A draft is fully validated only when both checks complete successfully.
If a check fails, use its output to make a relevant correction, then rerun that check.
Do not rerun a check against an unchanged draft.
Stop when both checks pass or when you cannot correct the remaining failures within scope.
If a check cannot run or still fails, report its status and blocker, and do NOT claim the draft is fully validated.

### W06: Return the draft

Return the changed file and a concise summary to the caller.

---

## Guardrails

### G01: Ground instructions in expertise

Keep the skill focused on its requested task.

### G02: Preserve intended meaning and scope

- Do NOT weaken a shared rule to silence one finding.
- Keep requested exceptions narrow.

---

## Resources

- [Best-practices guide][best-practices]
- [Description optimization guide][description-guide]
- [OpenCode skills][opencode-skills]
- [OpenCode agents][opencode-agents]
- [OpenCode commands][opencode-commands]

[best-practices]: https://agentskills.io/skill-creation/best-practices
[description-guide]: https://agentskills.io/skill-creation/optimizing-descriptions
[opencode-skills]: https://opencode.ai/docs/skills
[opencode-agents]: https://opencode.ai/docs/agents
[opencode-commands]: https://opencode.ai/docs/commands
