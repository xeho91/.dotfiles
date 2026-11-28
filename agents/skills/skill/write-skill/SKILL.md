---
name: write-skill
description: >-
  Use this skill to create or update an agent skill's `SKILL.md`.
  Use it when defining a skill's purpose, triggers, workflow, or instructions.
---

# Instructions

Provide reusable, task-specific expertise and instructions
that an agent can load for one narrowly scoped task.
The goal is expert guidance on the narrowest subject that still meets the task's needs.

Build the skill by following these instructions:

- Define scope and limits in [Boundaries](#boundaries).
- Gather request context and source material in [Input](#input).
- Use the template and state expected results in [Output](#output).
- Follow the drafting and review steps in [Workflow](#workflow).
- Preserve expertise and scope by following [Guardrails](#guardrails).
- Check completion requirements in [Checklist](#checklist).
- Consult supporting guidance in [Resources](#resources).

## Boundaries

### B01: Edit one skill file

- Create or update only the requested skill's `SKILL.md`.
- Do NOT create evaluation files or supporting files

### B02: Confirm a new skill's location

- Use `question` tool to ask the requester
  where to save a new skill before creating files.
- Do NOT assume a project-local or global path.

---

## Input

### I01: Task request

Use the request and its context to define the change.
Identify whether the task is to create a new skill or update one.

### I02: Existing skill

When updating a skill, read its current `SKILL.md`
and preserve unrelated content.

### I03: Expertise and source material

- Use expertise, examples, or project guidance supplied for the task.
- Use other supplied sources when they apply.

### I04: Missing information

Ask focused questions if missing details could change the purpose,
scope, or workflow.

---

## Output

### O01: Completion message

State which file changed.
State the review result and any validation step you could not complete.

### O02: Skill body template

- Use the following template for the required sections.
- Keep the optional sections only when they apply.

```md
---
name: <skill_id>
description: >-
  <skill_description>
---

# Instructions

<abstract_instructions>

## Boundaries

### B<XX>: <boundary_title>

<boundary_instruction>

---

## Input

### I<XX>: <input_title>

<input_requirement>

---

## Output

### O<XX>: <output_title>

<output_requirement>

---

<!-- Optional -->
## Workflow

### W<XX>: <workflow_step_title>

<workflow_step_instructions>

---

<!-- Optional -->
## Guardrails

### G<XX>: <workflow_guardrail_title>

<workflow_guardrail_instructions>

---

<!-- Optional -->
## Checklist

- [ ] **<checkitem_title>**
      <checkitem_instruction>

- [ ] **<checkitem_title>**
      <checkitem_instruction>

---

<!-- Optional -->
## Tooling

- **<tooling_title>**
  <tooling_instructions>

---

<!-- Optional -->
## Resources

- [<link_title>]

[<link_title>]: <link_url>
```

### O03: Frontmatter

Set a directory-matching ID and a trigger-focused description.

#### `<skill_id>`

Use a lowercase `kebab-case` ID.
Make it match the skill directory name.

#### `<skill_description>`

State what the skill does and when to use it.
Describe which task should trigger the skill, not who requests it.

### O04: Instructions

State the task-specific expertise and scope.

#### `<abstract_instructions>`

State the task-specific expertise the skill provides.
Define the skill's task and scope in direct language.

### O05: Section identifiers

Assign two-digit IDs, starting at 01 for each prefix.

#### `<XX>`

Replace the full placeholder with a two-digit number.
Start at `01` for each prefix and count up within that prefix.
Use the prefix that matches the section.
Replace `B<XX>` with `B01`.

### O06: Boundaries

Define the skill's limits, conditions, and handoffs.

#### `<boundary_title>`

Give the boundary a short, specific name.

#### `<boundary_instruction>`

State the limit, condition, or handoff that the agent must follow.

### O07: Input

Specify required inputs and what to do when they are missing.

#### `<input_title>`

Give the input type a short, specific name.

#### `<input_requirement>`

State what information or material the agent needs.
Explain how to handle missing input when it matters.

### O08: Output

Define the expected result and its format.

#### `<output_title>`

Give the output a short, specific name.

#### `<output_requirement>`

State the required content and format for the output.

### O09: Workflow (optional)

Give ordered steps when the task needs a sequence.

#### `<workflow_step_title>`

Use a short action phrase for each step.

#### `<workflow_step_instructions>`

State how to perform the step and any decision or check it requires.

### O10: Guardrails (optional)

State constraints for one or more workflow steps.

#### `<workflow_guardrail_title>`

Use a short title for the rule that constrains workflow steps.

#### `<workflow_guardrail_instructions>`

State the required limit or behavior.
Do NOT repeat a boundary unless the rule applies only during a workflow step.

### O11: Checklist (optional)

List checks that prove task completion.

#### `<checkitem_title>`

Use a short title for each completion check.

#### `<checkitem_instruction>`

State the condition that must be true for the check to pass.

### O12: Tooling (optional)

Specify the tool, when to use it, and required arguments.

#### `<tooling_title>`

Use a short title for the tool, command, or other resource.

#### `<tooling_instructions>`

State when and how to use it.
Include required arguments or a fallback when needed.

### O13: Resources (optional)

Link to supporting material the agent needs.

#### `<link_title>`

Use a short, human-readable title.
Use the same title in the link and its reference definition.

#### `<link_url>`

Use the canonical URL for the referenced resource.

---

## Workflow

### W01: Define the skill's purpose and scope

Identify its task, intended users, triggers, inputs, and expected outputs.
Keep it focused on one coherent area of expertise.

### W02: Choose the OpenCode artifact

When the request concerns OpenCode, decide whether it needs a skill,
an agent, or a command before drafting.

- Use a skill for reusable task expertise and instructions that apply
  across prompts.
- Use an agent for a distinct assistant profile, such as a role, model,
  permissions, or primary/subagent mode.
- Use a command for an explicit slash-invoked prompt template, often with
  arguments.

If an agent or command is a better fit, explain why and ask whether to change
the scope.
Do NOT create that artifact under this skill.

### W03: Read relevant guidance

Use the [best-practices guide][best-practices].
Ground the skill in supplied expertise, examples, or project guidance.
Do NOT fill information gaps with generic advice.

### W04: Draft or update the skill

Use a lowercase `kebab-case` directory name for the skill ID.
Set the frontmatter `name` to that exact ID.
Do NOT add a separate display title.

Start the description with when to use the skill.
Specify the task, not who requests it.
Describe activation intent, not instructions for using the skill.
Put actions such as asking clarifying questions in the body.
Add exclusions only for likely near-miss tasks.
Keep the description concise.

Start the body with the heading `# Instructions`.
State the task-specific expertise the skill provides.
Do NOT use the skill name as a body heading.
Follow the body template under `O02`.

Put decision rules next to the steps that use them.
Define required inputs, expected outputs, and uncertainty handling.

Use direct instructions for the agent.
Prefer commands and decision rules over explanations.
Include rationale only when it changes an action or decision.
Use concise paragraphs and short lists.
Avoid deeply nested lists and repeated guidance.

Limit prose lines to `120` characters.
Exclude fenced code examples and Markdown links from the count.
Start each new sentence on a new line.
Wrap lines at natural breaks without splitting phrases.

Use callouts only for risks, serious quality failures, or
context needed to avoid a wrong decision.
Keep routine steps and style preferences in normal text.

### W05: Review and validate

Load and follow `skill/review-skill` after drafting or updating the file.
Preserve intended meaning when fixing findings.
Do NOT weaken shared rules to silence one finding.
If an exception is requested, keep it narrow.
Test the exception and a similar case that must still trigger.
Apply review findings, then review the file again.

---

## Guardrails

### G01: Ground instructions in expertise

- Do NOT replace missing expertise with generic advice.
- Keep the skill focused on its requested task.

### G02: Preserve intended meaning and scope

- Preserve unrelated content during an update.
- Do NOT weaken a shared rule to silence one finding.
- Keep requested exceptions narrow.

### G03: Emphasize strict rules

Capitalize `NOT` in prohibitions and `ALWAYS` in unconditional rules.

---

## Checklist

- [ ] **Required sections**
      Include Boundaries, Input, and Output in that order.

- [ ] **Section identifiers**
      Replace each `<XX>` with a two-digit number starting at `01`
      for its prefix.

- [ ] **Review**
      Apply review findings and report checks that could not run.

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
