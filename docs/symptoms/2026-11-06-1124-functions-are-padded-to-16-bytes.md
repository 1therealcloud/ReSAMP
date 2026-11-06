# Functions are padded to 16 bytes

Family: tools

**Symptom:** a compiled function's section is padded to 16 bytes with `0x90`, whatever the original has after it: `8b01ff601c`
followed by eleven `0x90`s for a function the original pads with `0xcc`, and `0x90`s past the end of a 7-byte stub the next
function follows straight after. Even a naked function gets it.

**Try:** nothing, the tools handle it. `coff.py`'s `code_size` takes the trailing `0x90`s for padding, so only the code is
compared, `try-func.py` records the original's padding as the function's `fill`, and the build cuts the section down and lets
the linker pad it, starting wherever the function belongs. `CModelBase__clear_0` (padded with `0xcc`), `sub_403310` and
`sub_4033AA` (unaligned, naked) all gave the exact executable. Padding has to be one value, as the script fills with one, and
none has been seen mixed yet. What compiles to those unaligned stubs is unconfirmed: they call into `_TEXT_HA`, so they may not
be compiled C++ at all.
