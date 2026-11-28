---
name: serena
description: >-
  Use when you need language-aware navigation to find exact symbol definitions,
  references, implementations, or symbols in a file. Use GitNexus for broader
  code relationships and execution flows.
---

# Serena MCP

Use Serena for direct, language-aware navigation of source symbols.
Use this skill to find a symbol or inspect its definitions, references,
or implementations.

## Choose the right tool

- Use Serena for exact symbol definitions, references, and implementations.
- Use Serena to list the symbols in a known file.
- For codebase structure, symbol relationships, or execution flows,
  load and follow the `gitnexus/gitnexus-exploring` skill.
- For literal text searches, use the builtin `grep`.

## Workflow

1. Before the first Serena call in a session, load `initial_instructions`,
   unless the client already supplied them.
2. If you need a file overview, use `get_symbols_overview`.
3. Use `find_symbol` to locate the symbol.
   Give `relative_path` when you know its file or directory.
4. Use `find_referencing_symbols` to locate references to that symbol.
   Use `find_implementations` to locate implementations.
5. Read symbol bodies only when needed to answer the question.
   Verify important findings in source files.

## Resolve ambiguous matches

If Serena returns multiple matching symbols, do not assume they are the same.
Narrow the search with the file path, full name path, or symbol kind.
Use the selected symbol's path and name path for follow-up calls.
