# Functions are padded to 16 bytes

Family: tools

**Symptom:** `try-func.py` says `0x10 bytes against the original's 0x7` for a tiny function, even a naked one with the right
instructions, as `cl` pads each function's section to 16 bytes with `0x90`. `sub_403310` and `sub_4033AA` do this, as they
start at unaligned addresses and the next function follows straight after them.

**Try:** nothing in the source changes this, so a function like that can't be accepted as things stand. `sub_403D90`, which
is 16-byte aligned with the original's own `0x90`s after it, matched. What compiles to these unaligned stubs is unconfirmed:
they call into `_TEXT_HA`, so they may not be compiled C++ at all.
