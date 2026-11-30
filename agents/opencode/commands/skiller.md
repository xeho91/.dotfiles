---
description: >-
  Coordinate agent-skill creation, updates, and reviews with the existing General subagent.
---

# Skill Task

$ARGUMENTS

## Workflow

1. Check that the request is for an agent skill.
   For OpenCode requests, classify the artifact:
   - Use a skill for reusable task instructions.
   - Use an agent for a distinct role or profile, such as model, permissions, or mode.
   - Use a command for a slash-invoked prompt template.
   If an agent or command is a better fit, explain why and ask whether
   the user wants to continue with a skill.
   If the user confirms they want an agent or command, stop without starting a writer.
   Then identify whether the request is to create, update, or review a skill.
2. Identify the target `SKILL.md` path. Ask the user for the location before
   creating a new skill when they did not specify one.
3. For a create or update request, start a General subagent to write the skill.
   Tell it to load `skill/write-skill` and edit only the requested `SKILL.md`.
4. If the writer returns a question instead of a draft, ask the user.
   Start a new writer with the original request and the user's answer.
   Repeat until the writer returns a draft.
   Then start a new General subagent to review the file.
   Tell it to load `skill/review-skill`, review the original request and target,
   make no edits, and return the review report.
5. For a review-only request, start only the reviewer subagent.
6. If the verdict is `Ready`, stop. Do not revise remaining Minor findings
   unless the user asks.
7. If the verdict is `Needs changes`, send Blocker and Major findings to the
   writer for one revision. Then start one new review subagent.
8. If the follow-up verdict is still `Needs changes`, report the remaining
   findings and ask the user for direction. Do not start another revision cycle.
9. Report required validation that did not run as incomplete. Do not claim that
   all checks passed when required validation did not run.
