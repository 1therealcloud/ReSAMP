# Decompiling

How a function gets translated and proven, and what's known about making this compiler match. Everything here was seen
on this project. Add to it as you learn, and don't add what you haven't seen happen.

## How it works

The executable is built from `asm/`, one file per function, and always matches. Translated code goes in `src/` and is
never linked in: it's compiled on its own and compared against the original, so the build can't be broken by it, and
there's no non-matching build. The game doesn't need to be able to move, and it can't: nothing checks that it does.

A function counts as matched once it's in `config/matched.csv`, which `tools/try-func.py --accept` writes and the
pipeline checks again with `--all`. A file's asm can leave once all of that file matches.

Files go by their unit in `config/functions.csv`: `Game/Core/Entity.cpp` is `src/Game/Core/Entity.cpp`, and
`RenderWare/src/bacamera.cpp` is `src/RenderWare/src/bacamera.c`, as RenderWare is C.

## The loop

```sh
python3 tools/build.py                                     # once, for the original's bytes: must end in "matches"
python3 tools/try-func.py src/Game/Core/Entity.cpp         # lists what it compiled to, with their decorated names
python3 tools/try-func.py src/Game/Core/Entity.cpp 403e90 --symbol '?Foo@CEntity@@QAEXXZ'
python3 tools/try-func.py src/Game/Core/Entity.cpp 403e90 --symbol '?Foo@CEntity@@QAEXXZ' --accept
```

The comparison shows where the code differs, side by side, ours on the left. Bytes have to be the same other than what
the linker fills in, and that's checked too:

- a constant or string has to hold what the original's holds, so `55.0f` can't pass for `56.0f`;
- a function has to go to one address everywhere, and its name has to agree with a named label at that address, so
  calling the wrong function can't pass for the right one, though the bytes are the same;
- the listing at the end shows where each reference went. Read it: a placeholder label like `sub_4087E0` has no name to
  be checked against, so that one is on you.

## Compiler

VS.NET 2002: `cl` 13.00.9466, with `/O2 /Gy /GX /MT`, which `try-func.py` passes for you.

- The game's code matches at `/O2`. `/G5` matched only 4 of 15 test functions, against 14 of 15 without it.
- RenderWare's C needs `/O2 /G5`: 0 of 4 matched with the default scheduling. `try-func.py` adds it for `src/RenderWare/`.
- `/Gy` gives each function a section of its own, and hasn't been seen changing code.
- Most RenderWare objects in the SDK libraries are stamped with an unidentified tool, 48 build 9044, so some of it may
  never match with this compiler. Stop and say so rather than bending C around it.

## Declarations

- Only what the function needs has to be declared. `char pad[0x4e]` before the one member you use is fine while a class
  is being worked out, and the headers fill in as more of it is translated.
- Sizes and offsets come from this binary. Android's DWARF has the names and most of the shapes, but it's a different
  ABI and build: check every offset against the asm. A `CPed` isn't the same size on every platform.
- Don't define what a function refers to: leave statics and other functions declared only. The tool follows references
  to where the original's go, so nothing has to exist for it to compare.

## Names

`asm/` has labels from the Android symbols (`_ZN10CStreaming12RequestModelEii`) or placeholders (`sub_7A71CB`), while
`cl` decorates as `?RequestModel@CStreaming@@SAXHH@Z`. `try-func.py` lists the decorated ones. Nothing has to be renamed
for a comparison, as it goes by address.

## What can't be matched yet

- **Exception handling.** A function using `__ehhandler$...` (one with a `try`, or with a local that has a destructor)
  has funclets and tables elsewhere in the executable, which the tool can't compare. It refuses to accept those. Leave
  them for now and say so in the pull request.
- **Layout.** The tool looks at one function at a time, so the order of functions in a file isn't checked.

## Things that look like bugs and aren't

- `python3 tools/playtest.py` can stick on a loading screen on any build, the original too. It's the game's own race:
  `CdStreamSync` tests `sectors` and then sets `waiting`, while `StreamReaderThread` clears `sectors` and then tests
  `waiting`. The main thread in `CdStreamSync` and the reader in its semaphore wait mean that's what happened.
- `ML.EXE` starts a process per file at once, so what `tools/vc7.py` runs is `BATCH * JOBS` processes of about 9 MB each.
  Raise those and it'll run out of memory on the runners, which have 8 GB.

## Sources

Code and data may only be copied from the Android decompilation and its migrated IDA database. Everything else comes
from reversing this binary. Don't look at other GTA decompilations or reimplementations, in any form, however useful
they'd be.
