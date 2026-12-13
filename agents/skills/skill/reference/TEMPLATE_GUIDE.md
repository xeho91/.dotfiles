# Template Guide

Use this guide to understand what each placeholder represents and what content
belongs in each section of [TEMPLATE.md](TEMPLATE.md).

## Frontmatter

### `<skill_id>`

Use a lowercase `kebab-case` name that matches the skill directory.

### `<skill_description>`

- State what the skill helps accomplish and when to use it.
- Focus on the intent, not internal workflow.

---

## Instructions

### `<abstract_instructions>`

State the skill's purpose and intended outcome.
Add concise, linked breadcrumbs to relevant body sections.

---

## Boundaries

### `<boundary_title>`

Give the limit, condition, or handoff a short, specific name.

### `<boundary_instruction>`

State the limit, condition, or handoff the agent must follow.

---

## Input

### `<input_title>`

Give the input type a short, specific name.

### `<input_requirement>`

- State what information or material the agent needs.
- For missing required input,
  specify whether to ask with built-in `question` tool,
  use a defined default,
  or stop.

---

## Output

### `<output_title>`

Give the output a short, specific name.

### `<output_requirement>`

Define the expected result, required content, and format.

---

## Workflow

Add this section when the task needs ordered steps.

### `<workflow_step_title>`

Use a short action phrase.

### `<workflow_step_instructions>`

Explain how to perform the step and any decision or check it requires.
For validation or retry steps, define pass evidence
and what to do when a check fails or cannot run.
Set a retry limit or a clear stop-and-handoff condition.
See [S09](STANDARDS.md#s09-completion-and-exit-criteria).

---

## Guardrails

Add this section when workflow steps need constraints.

### `<workflow_guardrail_title>`

Give the constraint a short title.

### `<workflow_guardrail_instructions>`

- State the required limit or behavior.
- Do NOT repeat a boundary
  unless the constraint applies only during a workflow step.

---

## Checklist

Add this section when completion checks help verify the result.

### `<checkitem_title>`

Give each check a short title.

### `<checkitem_instruction>`

State the condition that must be true for the check to pass.

---

## Tooling

Add this section when the agent needs specific tools or commands.

### `<tooling_title>`

Specify the tool, command, or resource the skill uses.

### `<tooling_instructions>`

- State when and how to use it.
- Include required arguments or a fallback when needed.

---

## Resources

Add this section when the agent needs supporting material.

### `<link_title>`

- Use a short, human-readable title.
- Use the same title in the link and its reference definition.

### `<link_url>`

Use the canonical URL for the referenced resource.

---

## Section identifiers

### `<XX>`

Replace with the next two-digit number for the matching section prefix.
