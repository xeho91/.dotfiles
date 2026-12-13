# Skill Standards

Apply these standards to every `SKILL.md` file.

---

## S01: Frontmatter and activation

- Use a lowercase `kebab-case` `name` that matches the skill directory.
- Start with an activation condition for a specific user task, such as `Use when <task>`.
- State what the skill helps accomplish. Focus on user intent, not internal workflow.
- Put procedural instructions in the body.
- Add exclusions only for likely near-miss tasks.
- Keep the description concise.

---

## S02: Body structure

- Do NOT require empty sections or a separate `## Rules` section.
- Put each instruction in the section that matches its purpose.
- Put activation intent in the frontmatter, not a body section titled `When to Use`.

---

## S03: Section identifiers

- Use the prefix that matches the section.
- Replace `<XX>` with a two-digit number.
- Start each prefix at `01` and increment by one within that prefix.

---

## S04: Instruction content and clarity

- Keep each skill focused on one coherent task and its required expertise.
- Ground instructions in supplied expertise, examples, project guidance, or sources.
- Assign each instruction to the actor responsible for the action.
- Keep the agent's work within the skill's role and scope.
- Leave out-of-scope decisions to the caller and state the handoff.
- State what the agent must do and how to do it.
- Define required inputs, expected outputs, and uncertainty handling.
- Put decision rules next to the steps that use them.
- Use an instructive, imperative tone. Tell the agent what to do.
- Keep instructions concise and unambiguous.
- Do NOT state what is clear from context unless it changes an action or decision.
- Do NOT explain why unless the reason changes an action or decision.
- Use task-specific guidance instead of generic filler.
- Avoid repetition.
  Use a short reference when repetition is necessary.
- Keep change-prone limits and thresholds in one authoritative place.
  Link to that source instead of repeating them.

---

## S05: Prose, lists, and line breaks

- Write one instruction under a heading as prose.
- Use bullets for two or more peer instructions.
- Use numbered lists for ordered steps.
- Use checkboxes for completion checks.
- Start each sentence on a new line.
- Wrap lines at natural breaks without splitting phrases.

Single instruction:

```md
State the target path.
```

Multiple peer instructions:

```md
- Read the target file.
- Preserve unrelated content.
```

---

## S06: Emphasis and callouts

- Capitalize `NOT` in prohibitions and `ALWAYS` in unconditional rules.
- Use callouts only for risks, serious quality failures, high-impact rules,
  or context needed to avoid a wrong decision.
- Keep routine steps and style preferences in normal text.

---

## S07: Cross-references

- Link every cross-reference to another section, file, or source directly to its target.

---

## S08: Skill introduction

- State the skill's purpose and intended outcome below `# Instructions`.
- Bold the key phrase that states the intended outcome.
- Add concise bullets with linked breadcrumbs to relevant body sections.
- Keep the overview navigational.
  Do NOT repeat boundaries or detailed instructions from those sections.

---

## S09: Completion and exit criteria

- When a workflow includes validation or repeated attempts,
  define the observable evidence required for completion.
- State what to do when a required check fails or cannot run.
  Report those outcomes distinctly.
- Bound retries or iterations,
  or state a clear condition for stopping and handing off.
- Do NOT claim that validation passed without evidence.
