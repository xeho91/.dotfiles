---
name: write-agent
description: >-
  Use when creating or revising an OpenCode agent.
  Define its purpose, activation triggers, mode, permissions, instructions,
  and output so it behaves consistently.
---

# Write Agent

Create or revise an OpenCode agent for clear, consistent behavior.

## Workflow

### Scope and draft

1. Identify whether the user wants a new agent or a change to an existing one.
   For a new agent, ask where to save it if the location is not clear.
   For an existing agent, inspect its file first.
   Keep unrelated behavior unchanged.

2. Set the agent's purpose and limits before drafting.
   Define its intended users, purpose, limits, and output.
   Choose `primary`, `subagent`, or `all` based on how it will run.
   Ask one focused question if a missing choice changes the agent's behavior.

3. Read the current OpenCode agent-file documentation before writing frontmatter.
   Do not use remembered or deprecated field names.
   Inspect nearby agent files for repository conventions.

4. Write a concise description with clear activation triggers.
   Include direct user requests and indirect situations that need the agent.
   State the agent's purpose or expected result.

5. Write the body as operational instructions.
   State the agent's role and core task first.
   Add only the workflow, limits, and output format needed for reliable work.
   Make conditions, stop points, and permission limits explicit.
    Use wording that covers the number and type of inputs the agent may receive.
    Use clear, direct instructions at the level of detail the task needs.
    Avoid brittle decision trees and vague assumptions.
    If the target model is known, check its prompt guidance.
    Match instruction detail to the model and task.
    Start with the minimum useful prompt, then test it and add guidance
    to address observed failures.
    Prefer a few diverse examples of expected behavior over exhaustive
    edge-case lists.
    For agents used repeatedly, test representative cases and track
    prompt behavior as instructions change.
    See Anthropic's [context engineering guidance](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents)
    and OpenAI's [prompt engineering guide](https://developers.openai.com/api/docs/guides/prompt-engineering).

### Structure and checks

6. Use `# Instructions` as the top-level heading in Markdown agent files.
   Start with a short introduction to the agent's role and core task.
   For prompts with multiple sections, put `Your role is to:` before the role bullets.
   Put the core task in the first bullet.
   Use one bullet for each remaining major section.
   Each section bullet states its responsibility and links to that section,
   such as `- [Responsibility] - see [Input](#input)`.
   Use Markdown headings to separate sections.
   Order major sections as **Boundaries, Input, Output, Workflow, Guardrails**.
   Use Boundaries for hard limits and Guardrails for scope controls,
   tool-use rules, and stop conditions.
   Include Guardrails when the agent needs those operational controls.
   Use the Output section for response requirements.
   Add a subsection, such as `### Report Format`, when the agent needs a
   specific response structure.
   Do not add a standalone table of contents unless requested.

   Keep major section headings plain, such as `## Boundaries`.
   Give every rule or step under a major section a unique code,
   even when no other section references it.
   Use the section prefix and a two-digit sequence:
   `B01` for Boundaries, `I01` for Input, `O01` for Output,
   `W01` for Workflow, and `G01` for Guardrails.
   Put each code in a descriptive subsection heading,
   such as `### B01: Do not edit files`.
   Use each code once in the agent file.
   Keep a code when its title changes.
   Link to the rule from each reference,
   and update the fragment when the title changes.
   Check each fragment link against its heading's Markdown anchor.

7. Include a reason only when it helps the agent choose an action.
   Do not add generic rationale only to satisfy a prose-lint suggestion.
   Keep intentional emphasis, including all-caps words such as `NOT` or `CANNOT`.
   Follow the repository's Vale configuration instead of adding ignore comments.

8. Check that the frontmatter, prompt, and permissions agree.
   The prompt must not request actions denied by the permissions.
   Add model, color, or permission settings only when the task or repository
   conventions need them.

9. Check the completed agent file and its section links.
   Run Vale on the changed file when it is available,
   and treat findings that do not fit agent prompts as genre mismatches.
   Do not weaken a useful instruction just to silence those findings.
   Report relevant findings and checks that you could not run.

## Output

State which agent file you created or changed.
Summarize its role, trigger, mode, and important limits.
Report check results and unresolved decisions.
