---
name: match-chunk
description: Pick up one decomp-chunk issue of this repo (a source file's functions, still in assembly) and translate them to byte-matching C++ or RenderWare C, ending with a ready-to-open PR. Use when asked to decompile, match or take a chunk, an issue number, a source file or a function of GTA San Andreas PC.
---

# Decompiling a decomp-chunk issue

Each `decomp-chunk` issue is one source file and its functions, listed as a checklist. This skill gets you from the issue
number to a pull request; [docs/decompiling.md](../../../docs/decompiling.md) has the process and what's known about the
compiler.

## 0. Before anything else

Read [CONTRIBUTING.md](../../../CONTRIBUTING.md) and [docs/decompiling.md](../../../docs/decompiling.md), once per session,
and when a function won't match search `docs/decompiling.md` and `docs/symptoms/`, where new findings wait to be folded in.
The source rule there is absolute: only the Android decompilation (`../gtasa-android`) and its IDA database may be copied
from. Never search for or open another GTA decompilation or reimplementation, and pass that on to any agent you start.

Run `python3 tools/build.py` once and check it ends in `matches`. It needs `deps/` (`tools/extract-deps.sh`, or the zip from
`tools/package-deps.py`), but not the game. If it doesn't match before you've changed anything, stop and say so.

## 1. Get the chunk

```sh
gh issue view <N> --json title,body,comments
```

The body lists the functions with their address and size. It's a snapshot: a function in `config/matched.csv` as `matching`
is already done, so skip it. Read the comments, and leave alone anything someone else has claimed.

## 2. Claim it

Comment before starting, naming the whole chunk or the functions you take, and work on a branch from `main`:

```sh
gh issue comment <N> --body "Taking the whole chunk."
git switch -c chunk-<N>-<name>
```

## 3. Work through the functions, in address order

For each function:

1. Read `asm/text/<address>_<name>.asm`, and its callers and callees where that helps. If `../gtasa-android/src` has the
   function, start from it, but it's a different compiler and ABI: the asm decides, and every offset has to be checked.
2. Write it in `src/<unit>`, the unit from the issue's title. Declare what it uses, in a header shared by the chunk once
   there's more than a little of it. Globals can be defined with their original initial value, and the asm's copy stays the
   one that's linked. Declare every virtual function of a class, as vtables are compared entry by entry.
3. Compare until it matches. Run it with no address to get the decorated name:
   ```sh
   python3 tools/try-func.py src/<unit>
   python3 tools/try-func.py src/<unit> <address> --symbol '<decorated>'
   ```
4. Read the listing of where each reference went, as a placeholder label can't be checked for you.
5. `--accept` it, which takes its asm away and has the build link it in its place. Then `python3 tools/build.py --link-only`
   has to end in `matches`.

A failed compile is reported as a failure: never trust a result from one.

If it won't match after real effort but you understand it, record it with `--draft`, with a comment saying what differs,
and move on. It stays in `src/`, the asm stays too, and `--nonmatching` builds use it, so check it still links:
`python3 tools/build.py --nonmatching --link-only` (what it says is missing goes in `config/aliases.csv`, as `name,label`). If
you don't understand what it does, leave it alone and say so. Don't bend the code into nonsense to reach a match: a
workaround that contradicts what the code means needs a comment saying why.

Names: use Android's where it has them, and keep a placeholder otherwise. Never invent one.

## 4. Verify

```sh
python3 tools/build.py                    # must end in "matches"
python3 tools/try-func.py --all           # everything accepted still compares clean
python3 tools/build.py --nonmatching      # the drafts link
python3 tools/check-relocation.py         # if you added drafts: the game still moves
python3 tools/report.py --summary
```

## 5. Write down what you learned

Anything new (compiler behaviour, a technique, a fact about the game or the tools) goes in a new file in `docs/symptoms/`,
one finding each, never in docs/decompiling.md itself, so that parallel work doesn't conflict. Name it from
`date -u +%Y-%m-%d-%H%M`, never a date you work out, and give it a `Family:` line, as its
[README](../../../docs/symptoms/README.md) describes. Only write what you saw happen, with the code that shows it.

## 6. Commit and open the PR

New commits, no amend, no force-push, and never commit to `main`. The body says which functions matched, which you left
(one line on why each) and that the checks passed. `Refs #N` for part of a chunk, `Closes #N` only when every function in
it matches. Don't write "close #N" in a sentence meaning the opposite, as GitHub closes it anyway. Merging is the
maintainer's job.
