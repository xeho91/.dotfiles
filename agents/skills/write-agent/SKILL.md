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
   State who will use it, what it does, what it must not do, and what it returns.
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

### Structure and checks

6. Use `# Instructions` as the top-level heading in Markdown agent files.
   Start with a short introduction to the agent's role and core task.
   For prompts with multiple sections, add a natural introduction that describes
   and links to each major section.
   Use `## Output` for response requirements.
   Add a subsection, such as `### Report Format`, when the agent needs a
   specific response structure.
   Do not add a standalone table of contents unless requested.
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
   When Vale is available, run it on the changed file.
   Treat findings that do not fit agent prompts as genre mismatches.
   Do not weaken a useful instruction just to silence those findings.
   Report relevant findings and checks that you could not run.

## Output

State which agent file you created or changed.
Summarize its role, trigger, mode, and important limits.
Report check results and unresolved decisions.
