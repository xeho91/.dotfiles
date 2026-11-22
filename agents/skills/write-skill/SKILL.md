---
name: write-skill
description: >-
  Use this skill to create or update an agent skill's `SKILL.md`.
  Use it when defining a skill's purpose, triggers, workflow, or instructions.
  Ask focused questions
  when missing details could change the skill's purpose or workflow.
---

# Writing Skill

Create or update one agent skill's `SKILL.md` file.
Use `review-skill` for review and validation.
Apply its findings here.

## Workflow

1. **Define the requested change.**

   - Identify whether the user wants a new skill or an update.
   - Identify the skill's purpose and intended users.
   - For an update, read the current `SKILL.md` and preserve unrelated content.

2. **Read the skill creation guidance.**

   - Use the [Agentskills best-practices guide]

   - Ground the skill in the user's expertise or examples,
     or project guidance,
     or other supplied source material.
     > [!CAUTION]
     > Do NOT fill gaps with generic advice.

3. **Draft or update `SKILL.md`.**

   - For a new skill, ask the user where to save it before creating files.
     Do not assume a project-local or global path.

   - Use a lowercase `kebab-case` directory name for the skill ID.

   - Set `name` to a readable display name.

   - Start `description` with when to use the skill. Describe user intent,
     include useful trigger cases, and keep it concise.

   - Give the body a clear purpose and a procedure the agent can follow.

   - Make required inputs, decision rules, and outputs explicit.
     Aim for consistent decisions and output formats when inputs match.

   - Format the skill so people can scan, understand, and review it easily.
     Use descriptive headings, concise paragraphs, and short lists.
     Keep the heading hierarchy clear and avoid deeply nested lists.

   - Limit prose lines to `120` characters.
     Exclude fenced code examples and Markdown links from the count.
     Wrap prose at natural points, such as after a sentence or clause,
     or at a comma.
     Start each new sentence on a new line.
     Break at commas when this helps the reader,
     even if the line is shorter than `120` characters.
     Start a new line with a conjunction, such as `or`,
     when that keeps the phrase easy to read.
     Do not split a phrase if the break makes it harder to read.

   - Use callouts only when missing the point could cause harm,
     a serious quality failure, or a wrong decision.
     Use `[!CAUTION]` for serious risks or pitfalls.
     Use `[!IMPORTANT]` for mandatory, high-impact rules.
     Use `[!NOTE]` for context needed to avoid a wrong decision.
     Keep routine steps and style preferences in normal text.
     Place each callout near the instruction it supports.

   - Include only details the agent needs for this task.
     Prefer concrete steps over general advice.

   - Keep the scope coherent.
     Add examples only when they prevent ambiguity.

   - Keep each skill focused on one coherent area of expertise or task.
     Split unrelated goals into separate skills.

   - Keep the skill concise.
     Remove repeated rules and details the agent already knows.
     Do not create supporting files to move extra content.

4. **Keep the requested scope.**

   - Edit only the requested `SKILL.md` file.
   - Do not create evaluation files, scripts, references,
     or other supporting files unless the user asks.

5. **Review and validate.**

   - Load and follow `review-skill` after you draft or update the file.
   - Apply its findings, then review the file again.
   - Report the review result and any validation step you could not run.

---

## Output

After the change, state what file you created or updated.
State the review result and any validation step you could not complete.

[Agentskills best-practices guide]: https://agentskills.io/skill-creation/best-practices
