#!/usr/bin/env python3
"""Compiles a source file and compares its functions against the original's, which is how a function gets matched.

usage: try-func.py SOURCE                                  what it compiled to, and how its matched functions do
       try-func.py SOURCE ADDRESS --symbol DECORATED [--accept]   compare one function, and record it if it matches
       try-func.py --all                                   check everything in config/matched.csv

Run build.py first, as the original's bytes come from its output. config/matched.csv is what report.py counts.

Bytes have to be the same other than what the linker fills in, and that has to be right too: each reference is followed
to where the original's goes, a function has to go to one address everywhere, and a constant has to hold the same data.
"""
import argparse
import csv
import os
import re
import struct
import subprocess
import sys

import pefile
from capstone import CS_ARCH_X86, CS_MODE_32, Cs

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build
import vc7

MATCHED = os.path.join(build.ROOT, "config", "matched.csv")
FUNCTIONS = os.path.join(build.ROOT, "config", "functions.csv")
OBJ = os.path.join(build.BUILD, "src")
INCLUDES = [os.path.join(build.ROOT, "src"), os.path.join(vc7.ROOT, "deps", "rw36", "RW36", "Graphics", "rwsdk", "include", "d3d9")]
# the game's own flags, and RenderWare's, which schedules for the Pentium
CL_FLAGS = ["/nologo", "/c", "/O2", "/Gy", "/GX", "/MT"]
RENDERWARE_FLAGS = ["/G5"]
RENDERWARE = "RenderWare"
SECTION_SIZE = 40
SYMBOL_SIZE = 18
RELOCATION_SIZE = 10
DIR32 = 6
REL32 = 20
COMDAT = 0x1000
EXECUTE = 0x20000000
# what pads a function up to the next one
PADDING = (0xcc, 0x90, 0x00)
FIELDS = ["address", "source", "symbol"]
CONTEXT = 3
EXCEPTION_HANDLER = "__ehhandler$"
DECORATED = re.compile(r"\?(\w+)@(?:(\w+)@)?@")
PLACEHOLDER = re.compile(r"(sub|loc|nullsub|unknown_libname|dummy)_")


class Object:
    """The sections, symbols and relocations of a COFF object."""

    def __init__(self, path):
        with open(path, "rb") as f:
            data = f.read()
        count, _, table, symbols = struct.unpack_from("<HIII", data, 2)
        strings = table + symbols * SYMBOL_SIZE

        def name_at(raw):
            if raw[:4] == b"\0\0\0\0":
                start = strings + struct.unpack("<I", raw[4:8])[0]
                return data[start : data.index(b"\0", start)].decode()
            return raw.rstrip(b"\0").decode()

        self.sections = []
        for i in range(count):
            offset = 20 + i * SECTION_SIZE
            name = name_at(data[offset : offset + 8]) if data[offset] != ord("/") else data[offset : offset + 8].decode()
            size, raw, relocations, _, number, _, flags = struct.unpack_from("<4xIIIIHHI", data, offset + 12)
            self.sections.append({
                "name": name, "data": data[raw : raw + size], "flags": flags,
                "relocations": [
                    struct.unpack_from("<IIH", data, relocations + j * RELOCATION_SIZE) for j in range(number)
                ],
            })
        self.symbols = {}
        i = 0
        while i < symbols:
            offset = table + i * SYMBOL_SIZE
            value, section, kind, storage, aux = struct.unpack_from("<IhHBB", data, offset + 8)
            self.symbols[i] = (name_at(data[offset : offset + 8]), section, value, storage, kind)
            i += 1 + aux

    def functions(self):
        """Function symbols defined here, as {name: section}."""
        return {
            name: section - 1 for name, section, value, storage, kind in self.symbols.values()
            if section > 0 and storage == 2 and kind & 0x20 and self.sections[section - 1]["flags"] & EXECUTE
        }


def compile_source(source):
    os.makedirs(OBJ, exist_ok=True)
    stem = os.path.splitext(os.path.basename(source))[0]
    flags = CL_FLAGS + (RENDERWARE_FLAGS if RENDERWARE in source.split(os.sep) else [])
    includes = [f"/I{vc7.winpath(path)}" for path in INCLUDES]
    result = vc7.run("CL.EXE", flags + includes + [f"/Fo{stem}.obj", vc7.winpath(source)], OBJ)
    print(result.stdout[-2000:], end="")
    path = os.path.join(OBJ, stem + ".obj")
    if result.returncode:
        # an old object would pass for this one
        if os.path.exists(path):
            os.remove(path)
        sys.exit("didn't compile")
    return Object(path)


class Original:
    def __init__(self):
        self.pe = pefile.PE(build.OUTPUT, fast_load=True)
        self.image = bytes(self.pe.get_memory_mapped_image())
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        with open(FUNCTIONS) as f:
            self.sizes = {int(row["address"], 16): (int(row["size"]), row["name"]) for row in csv.DictReader(f)}

    def bytes_at(self, address, size):
        return self.image[address - self.base : address - self.base + size]

    def dword(self, address):
        return struct.unpack("<I", self.bytes_at(address, 4))[0]


def show(code, address):
    md = Cs(CS_ARCH_X86, CS_MODE_32)
    return [f"{i.address:08x} {i.bytes.hex():16} {i.mnemonic} {i.op_str}" for i in md.disasm(code, address)]


def compare(obj, symbol, address, original, targets):
    """Returns what's wrong with the function, which is nothing if it matches."""
    section = obj.sections[obj.functions()[symbol]]
    code = section["data"]
    if address not in original.sizes:
        return [f"nothing starts at {address:x}"]
    size, _ = original.sizes[address]
    if len(code) > size:
        return [f"{len(code):#x} bytes against the original's {size:#x}"]
    want = original.bytes_at(address, len(code))
    masked = set()
    problems = []
    for offset, index, kind in section["relocations"]:
        masked.update(range(offset, offset + 4))
        name, target_section, value, storage, _ = obj.symbols[index]
        addend = struct.unpack_from("<i", code, offset)[0]
        stored = struct.unpack_from("<I", want, offset)[0]
        if kind == DIR32:
            target = (stored - addend) & 0xffffffff
        elif kind == REL32:
            target = (address + offset + 4 + stored - addend) & 0xffffffff
        else:
            problems.append(f"+{offset:x}: relocation type {kind}")
            continue
        if target_section > 0 and obj.sections[target_section - 1] is section:
            if target != address + value:
                problems.append(f"+{offset:x}: {name} is at {address + value:x}, the original's at {target:x}")
            continue
        if target_section > 0 and not obj.sections[target_section - 1]["flags"] & EXECUTE:
            data = obj.sections[target_section - 1]["data"][value:]
            if original.bytes_at(target, len(data)) != data:
                problems.append(f"+{offset:x}: {name} doesn't hold what {target:x} holds")
            continue
        if targets.setdefault(name, target) != target:
            problems.append(f"+{offset:x}: {name} went to {targets[name]:x} before, and to {target:x} here")
        # names that disagree mean the right bytes call the wrong function, which nothing else here can see
        label = original.sizes.get(target, (0, ""))[1]
        decorated = DECORATED.match(name)
        if label and decorated and not PLACEHOLDER.match(label) and not all(p in label for p in decorated.groups() if p):
            problems.append(f"+{offset:x}: {name} went to {label}")
    different = [i for i in range(len(code)) if i not in masked and code[i] != want[i]]
    if different:
        problems.append(f"{len(different)} bytes differ, the first at +{different[0]:x}")
        first = different[0]
        ours = show(code, address)
        theirs = show(want, address)
        at = next((i for i, line in enumerate(ours) if int(line[:8], 16) - address >= first), 0)
        for line in range(max(0, at - CONTEXT), min(max(len(ours), len(theirs)), at + CONTEXT + 1)):
            a = ours[line] if line < len(ours) else ""
            b = theirs[line] if line < len(theirs) else ""
            problems.append(f"  {'>' if a != b else ' '} {a:58} | {b}")
    if not all(byte in PADDING for byte in original.bytes_at(address + len(code), size - len(code))):
        problems.append(f"{len(code):#x} bytes against the original's {size:#x}")
    if any(obj.symbols[index][0].startswith(EXCEPTION_HANDLER) for _, index, _ in section["relocations"]):
        problems.append("exception handling: its funclets and tables can't be compared yet")
    return problems


def read_matched():
    if not os.path.exists(MATCHED):
        return []
    with open(MATCHED) as f:
        return list(csv.DictReader(f))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("source", nargs="?")
    parser.add_argument("address", nargs="?")
    parser.add_argument("--all", action="store_true")
    parser.add_argument("--symbol")
    parser.add_argument("--accept", action="store_true")
    options = parser.parse_args()
    original = Original()
    matched = read_matched()
    targets = {}
    if options.all:
        sources = sorted({row["source"] for row in matched})
    elif options.source:
        sources = [os.path.relpath(os.path.abspath(options.source), build.ROOT).replace(os.sep, "/")]
    else:
        parser.error("a source file or --all")
    failed = 0
    for source in sources:
        obj = compile_source(os.path.join(build.ROOT, source))
        jobs = [(int(row["address"], 16), row["symbol"]) for row in matched if row["source"] == source]
        if options.address:
            if not options.symbol:
                sys.exit("--symbol says which function to compare it against")
            jobs = [(int(options.address, 16), options.symbol)]
        elif not options.all:
            print("\n".join(sorted(set(obj.functions()) - {symbol for _, symbol in jobs})))
        for address, symbol in jobs:
            if symbol not in obj.functions():
                print(f"{symbol} isn't in {source}")
                failed += 1
                continue
            problems = compare(obj, symbol, address, original, targets)
            print(f"{address:08x} {original.sizes.get(address, (0, '?'))[1]}: {'matches' if not problems else 'DIFFERS'}")
            for problem in problems:
                print(f"  {problem}")
            failed += bool(problems)
            known = any(int(row["address"], 16) == address for row in matched)
            if options.accept and not problems and not known:
                matched.append({"address": f"{address:x}", "source": source, "symbol": symbol})
    if options.accept:
        with open(MATCHED, "w", newline="") as f:
            writer = csv.DictWriter(f, FIELDS, lineterminator="\n")
            writer.writeheader()
            writer.writerows(sorted(matched, key=lambda row: int(row["address"], 16)))
    if not options.all:
        for name, target in sorted(targets.items(), key=lambda item: item[1]):
            print(f"  {name} -> {target:x} {original.sizes.get(target, (0, '?'))[1]}")
    print(f"{failed} failed")
    sys.exit(1 if failed else 0)


main()
