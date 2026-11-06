# Contributing

The code is split into chunks, one per source file, each a
[GitHub issue](https://github.com/Almamu/gtasa-pc-matching/issues?q=is%3Aopen%20is%3Aissue%20label%3Adecomp-chunk%20sort%3Acreated-asc)
with a checklist of its functions. Anyone, person or AI agent, can pick one up. [docs/decompiling.md](docs/decompiling.md)
has how it's done.

## Rules

- **Sources.** Code and data may only be copied from the Android decompilation and its migrated IDA database. Everything
  else comes from reversing this binary. Don't look at other GTA decompilations or reimplementations.
- **The build has to match.** `tools/build.py` has to end in `matches` on every commit. A function counts once
  `tools/try-func.py --accept` takes it. Code that works but doesn't match yet is a `--draft`, with a comment saying what
  differs: it stays in `src/` and goes in the non-matching build.
- **Names stay honest.** A placeholder is better than a guess.

## Claiming work

Comment on the issue before you start, saying what you're taking. The whole chunk is preferred, as its functions tend to
share classes and data, but a few functions are fine: name them so others can take the rest. If you stop partway, say
what's done and what's left. An issue claimed in its comments is taken, unless the claim is old and nothing came of it.

Only the game and RenderWare get decompiled. Libraries (D3DX, libjpeg, libpng, zlib, QuickTime and the C runtime) are to
be imported, so they have no issues.

## Pull requests

Work on a branch from `main`, with one pull request per chunk or part of one. Say which functions matched, which you
left and why. Use `Refs #N` for part of a chunk and `Closes #N` only when every function in it matches.

Anything new you learn goes in a new dated file in [docs/symptoms/](docs/symptoms/README.md), not in `docs/decompiling.md`,
so that pull requests don't conflict. The files get folded into it from time to time.
