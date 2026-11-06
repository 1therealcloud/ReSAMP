# New symptoms

Findings for the symptom tables in [decompiling.md](../decompiling.md#symptoms) that haven't been folded into them yet: one
file per finding, so that pull requests don't all append to the same table.

- Anything new goes here, not in `decompiling.md`: compiler behaviour, techniques, facts about the game or the tools. Only
  write what you saw happen, with the function or code that shows it.
- Check the tables and this folder first. If a finding is already here, extend its file. If one in the tables turns out to
  be wrong, add a file saying so.
- Name the file after the time and the symptom, taking the time from `date -u +%Y-%m-%d-%H%M`, never one you work out, so
  the folder sorts by date: `2026-11-06-0912-swapped-float-operands.md`.
- Write it as a `Family:` line and two short paragraphs:

  ```markdown
  # Swapped float operands

  Family: floats

  **Symptom:** what the difference looks like.

  **Try:** what fixed it, with the function where it did.
  ```

  For a fact or a technique, the symptom is what you'd see when you need it and the try is what to do about it.

  `Family` is required, and names the table the finding belongs to: `flow` (conditions, switches and branch layout),
  `order` (statement and expression order), `calls` (calls and inlining), `loops`, `floats`, `locals` (registers, locals and
  the stack frame), `classes` (classes, vtables and exception handling), `data` (globals and constants), `game` (what the
  code does), or `tools` (the build, the tools and the toolchain).
- A maintainer runs `tools/foldsymptoms.py` now and then (past ~20 staged files, say) as one pull request: it appends each
  file as a row at the end of its family's table, oldest first, lists it below and deletes it (`--dry-run` shows what it
  would do).

Search both: `grep -ri <word> docs/decompiling.md docs/symptoms`.

## Folded files

Each of these is now a row of the table named beside it:

| File | Section |
|---|---|
