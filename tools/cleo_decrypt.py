#!/usr/bin/env python3
# decrypts cleo scripts that decrypt themselves at the start (0A9F, 0A8D, 0A8C on their own code): runs the script
# from its start on a small scm vm with the script's memory at made up addresses, until the first command the vm
# doesn't know (the real code), then writes the decrypted file
#
# with sanny builder's library (sa.json, github.com/sannybuilder/library) it also walks the decrypted code from its
# start and counts the commands of each extension (sampfuncs, cleo, ...) the scripts use
#
# usage: cleo_decrypt.py <script.cs or folder>... [-o out_dir] [-l sa.json] [-v]

import argparse
import json
import os
import re
import struct
import sys
from collections import Counter, defaultdict

CODE_BASE = 0x10000000
STRUCT_BASE = 0x20000000
GLOBALS_BASE = 0x30000000
STRUCT_SIZE = 0xE0
NUM_LOCALS = 34
MAX_STEPS = 50000000
# commands before the decryption that only take arguments: wait, script_name, write_debug
SKIPPED = {0x0001: 1, 0x03A4: 1, 0x0662: 1}

COMMANDS_H = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "source", "Scripts", "commands.h")


def load_command_names():
    names = {}
    index = 0
    with open(COMMANDS_H, encoding="utf-8", errors="replace") as f:
        for line in f:
            m = re.match(r"\s*(COMMAND_\w+)\s*(?:=\s*(\w+))?\s*,", line)
            if not m:
                continue
            if m.group(2):
                index = int(m.group(2), 0)
            names[index] = m.group(1)[len("COMMAND_"):]
            index += 1
    return names


NAMES = load_command_names()


def s32(v):
    v &= 0xFFFFFFFF
    return v - 0x100000000 if v & 0x80000000 else v


def f2i(f):
    return struct.unpack("<I", struct.pack("<f", f))[0]


def i2f(i):
    return struct.unpack("<f", struct.pack("<I", i & 0xFFFFFFFF))[0]


class Stop(Exception):
    pass


class VM:
    def __init__(self, code, verbose):
        self.code = bytearray(code)
        self.verbose = verbose
        self.pc = 0
        self.locals = [0] * NUM_LOCALS
        self.globals = {}
        self.stack = []
        self.calls = []
        self.cmp = False
        self.andor_and = False
        self.andor_left = 0
        self.not_flag = False
        self.writes = 0
        self.waits = {}
        self.unknown_reads = 0
        self.command = 0
        self.command_pc = 0

    def log(self, text):
        if self.verbose:
            print("  %06X %04X %s" % (self.command_pc, self.command, text))

    # bytes

    def u8(self):
        if self.pc >= len(self.code):
            raise Stop("ran past the end")
        v = self.code[self.pc]
        self.pc += 1
        return v

    def read(self, fmt):
        size = struct.calcsize(fmt)
        if self.pc + size > len(self.code):
            raise Stop("ran past the end")
        v = struct.unpack_from(fmt, self.code, self.pc)[0]
        self.pc += size
        return v

    # arguments: ("val", raw) or ("var", key) with key ("l", index) or ("g", offset)

    def arg(self):
        t = self.u8()
        if t == 0:
            return ("end", None)
        if t == 1:
            return ("val", self.read("<i") & 0xFFFFFFFF)
        if t == 2:
            return ("var", ("g", self.read("<H")))
        if t == 3:
            return ("var", ("l", self.read("<H")))
        if t == 4:
            return ("val", self.read("<b") & 0xFFFFFFFF)
        if t == 5:
            return ("val", self.read("<h") & 0xFFFFFFFF)
        if t == 6:
            return ("val", self.read("<I"))
        if t in (7, 8):
            base = self.read("<H")
            index_var = self.read("<H")
            self.read("<b")
            flags = self.read("<B")
            index = s32(self.get(("g", index_var) if flags & 0x80 else ("l", index_var)))
            return ("var", ("g", base + 4 * index) if t == 7 else ("l", base + index))
        if t == 9:
            self.pc += 8
            return ("str", None)
        if t in (0x0A, 0x0B, 0x10, 0x11):
            v = self.read("<H")
            return ("var", ("g", v) if t in (0x0A, 0x10) else ("l", v))
        if t in (0x0C, 0x0D, 0x12, 0x13):
            self.pc += 6
            return ("var", None)
        if t == 0x0E:
            length = self.u8()
            self.pc += length
            return ("str", None)
        if t == 0x0F:
            self.pc += 16
            return ("str", None)
        raise Stop("bad argument type %02X" % t)

    def get(self, key):
        if key is None:
            return 0
        kind, index = key
        if kind == "l":
            return self.locals[index] if 0 <= index < NUM_LOCALS else 0
        return self.globals.get(index, 0)

    def set(self, key, value):
        if key is None:
            return
        kind, index = key
        if kind == "l":
            if 0 <= index < NUM_LOCALS:
                self.locals[index] = value & 0xFFFFFFFF
        else:
            self.globals[index] = value & 0xFFFFFFFF

    def value(self):
        kind, v = self.arg()
        if kind == "val":
            return v
        if kind == "var":
            return self.get(v)
        raise Stop("expected a number")

    def var(self):
        kind, v = self.arg()
        if kind != "var":
            raise Stop("expected a variable")
        return v

    def skip_to_end(self):
        while self.arg()[0] != "end":
            pass

    # memory

    def struct_bytes(self):
        data = bytearray(STRUCT_SIZE)
        struct.pack_into("<I", data, 0x10, CODE_BASE)
        struct.pack_into("<I", data, 0x14, CODE_BASE + self.pc)
        for i in range(NUM_LOCALS):
            struct.pack_into("<I", data, 0x3C + 4 * i, self.locals[i])
        data[0xC5] = 1 if self.cmp else 0
        return data

    def mem_read(self, addr, size):
        if CODE_BASE <= addr and addr + size <= CODE_BASE + len(self.code):
            return int.from_bytes(self.code[addr - CODE_BASE:addr - CODE_BASE + size], "little")
        if STRUCT_BASE <= addr and addr + size <= STRUCT_BASE + STRUCT_SIZE:
            off = addr - STRUCT_BASE
            return int.from_bytes(self.struct_bytes()[off:off + size], "little")
        if GLOBALS_BASE <= addr < GLOBALS_BASE + 0x100000:
            v = 0
            for i in range(size):
                a = addr - GLOBALS_BASE + i
                v |= ((self.globals.get(a & ~3, 0) >> (8 * (a & 3))) & 0xFF) << (8 * i)
            return v
        self.unknown_reads += 1
        self.log("read of %08X, not the script's memory" % addr)
        return 0

    def mem_write(self, addr, size, value):
        data = value.to_bytes(4, "little")[:size] if size <= 4 else bytes([value & 0xFF]) * size
        if CODE_BASE <= addr and addr + len(data) <= CODE_BASE + len(self.code):
            self.code[addr - CODE_BASE:addr - CODE_BASE + len(data)] = data
            self.writes += 1
            return
        if STRUCT_BASE <= addr and addr + len(data) <= STRUCT_BASE + STRUCT_SIZE:
            s = self.struct_bytes()
            off = addr - STRUCT_BASE
            s[off:off + len(data)] = data
            self.pc = struct.unpack_from("<I", s, 0x14)[0] - CODE_BASE
            for i in range(NUM_LOCALS):
                self.locals[i] = struct.unpack_from("<I", s, 0x3C + 4 * i)[0]
            return
        if GLOBALS_BASE <= addr < GLOBALS_BASE + 0x100000:
            for i, b in enumerate(data):
                a = addr - GLOBALS_BASE + i
                w = self.globals.get(a & ~3, 0)
                shift = 8 * (a & 3)
                self.globals[a & ~3] = (w & ~(0xFF << shift)) | (b << shift)
            return
        self.log("write to %08X, not the script's memory" % addr)

    # flow

    def jump(self, label):
        label = s32(label)
        if label >= 0:
            raise Stop("jump to a main.scm label %d" % label)
        self.pc = -label

    def condition(self, result):
        if self.not_flag:
            result = not result
        if self.andor_left > 0:
            self.cmp = (self.cmp and result) if self.andor_and else (self.cmp or result)
            self.andor_left -= 1
        else:
            self.cmp = result

    # commands

    def generic(self, name):
        is_float = "FLOAT" in name

        def num(v):
            return i2f(v) if is_float else s32(v)

        def raw(v):
            return f2i(v) if is_float else int(v)

        if name.startswith("IS_") and ("GREATER" in name or "EQUAL" in name) and "VAR" in name:
            a, b = num(self.value()), num(self.value())
            if "NOT_EQUAL" in name:
                r = a != b
            elif "GREATER_OR_EQUAL" in name:
                r = a >= b
            elif "GREATER" in name:
                r = a > b
            else:
                r = a == b
            self.condition(r)
            return True
        m = re.match(r"(SET|ADD|SUB|MULT|DIV)_", name)
        if not m or "TIMED" in name or "VAR" not in name:
            return False
        op = m.group(1)
        if op == "SET" and not re.match(r"SET_L?VAR_(INT|FLOAT)(_TO_L?VAR_(INT|FLOAT))?$", name):
            return False
        dst = self.var()
        src = self.value()
        if op == "SET":
            self.set(dst, src)
            return True
        a, b = num(self.get(dst)), num(src)
        if op == "ADD":
            r = a + b
        elif op == "SUB":
            r = a - b
        elif op == "MULT":
            r = a * b
        elif b == 0:
            r = 0
        else:
            r = a / b if is_float else int(a / b)
        self.set(dst, raw(r))
        return True

    def step(self):
        self.command_pc = self.pc
        op = self.read("<H")
        self.not_flag = bool(op & 0x8000)
        op &= 0x7FFF
        self.command = op
        name = NAMES.get(op, "")

        if op == 0x0000:
            return
        # the same wait again with nothing decrypted since: the real code's loop
        if op == 0x0001:
            if self.waits.get(self.command_pc) == self.writes:
                raise Stop("stopped in a wait loop")
            self.waits[self.command_pc] = self.writes
        if op in SKIPPED:
            for _ in range(SKIPPED[op]):
                self.arg()
            return
        if op == 0x0002:
            self.jump(self.value())
            return
        if op == 0x004C:
            label = self.value()
            if self.cmp:
                self.jump(label)
            return
        if op == 0x004D:
            label = self.value()
            if not self.cmp:
                self.jump(label)
            return
        if op == 0x0050:
            label = self.value()
            self.stack.append(self.pc)
            self.jump(label)
            return
        if op == 0x0051:
            if not self.stack:
                raise Stop("return without gosub")
            self.pc = self.stack.pop()
            return
        if op == 0x00D6:
            # 1-8: and of 2-9 conditions, 21-28: or of them
            state = s32(self.value())
            self.andor_and = 1 <= state <= 8
            self.andor_left = state + 1 if self.andor_and else state - 19 if 21 <= state <= 28 else 0
            self.cmp = self.andor_and
            return
        if op == 0x0A8C:
            addr, size, value = self.value(), s32(self.value()), self.value()
            self.value()
            self.mem_write(addr, size, value)
            return
        if op == 0x0A8D:
            addr, size = self.value(), s32(self.value())
            self.value()
            self.set(self.var(), self.mem_read(addr, min(size, 4)))
            return
        if 0x0A8E <= op <= 0x0A91:
            a, b = s32(self.value()), s32(self.value())
            r = [a + b, a - b, a * b, int(a / b) if b else 0][op - 0x0A8E]
            self.set(self.var(), r)
            return
        if op == 0x0A9F:
            self.set(self.var(), STRUCT_BASE)
            return
        if op == 0x0AB1:
            label, count = self.value(), s32(self.value())
            args = [self.value() for _ in range(count)]
            self.calls.append((self.pc, list(self.locals), self.cmp, self.andor_and, self.andor_left, self.not_flag))
            self.locals = (args + [0] * NUM_LOCALS)[:NUM_LOCALS]
            self.cmp, self.andor_left = False, 0
            self.jump(label)
            return
        if op == 0x0AB2:
            if not self.calls:
                raise Stop("ret without cleo_call")
            count = s32(self.value())
            results = [self.value() for _ in range(count)]
            ret, saved, cmp, andor_and, andor_left, not_flag = self.calls.pop()
            result = self.cmp
            self.locals = saved
            self.pc = ret
            self.cmp, self.andor_and, self.andor_left, self.not_flag = cmp, andor_and, andor_left, not_flag
            self.condition(result)
            for r in results:
                self.set(self.var(), r)
            self.skip_to_end()
            return
        if op == 0x0AC6:
            label = s32(self.value())
            self.set(self.var(), CODE_BASE - label if label < 0 else 0)
            return
        if op == 0x0AC7:
            key = self.var()
            kind, index = key
            self.set(self.var(), STRUCT_BASE + 0x3C + 4 * index if kind == "l" else GLOBALS_BASE + index)
            return
        if 0x0B10 <= op <= 0x0B16:
            a, b = (self.value(), 0) if op == 0x0B13 else (self.value(), self.value())
            r = {0x0B10: lambda: a & b, 0x0B11: lambda: a | b, 0x0B12: lambda: a ^ b, 0x0B13: lambda: ~a,
                 0x0B14: lambda: s32(a) % s32(b) if b else 0, 0x0B15: lambda: a >> (b & 31),
                 0x0B16: lambda: a << (b & 31)}[op]()
            self.set(self.var(), r)
            return
        if 0x0B17 <= op <= 0x0B1D:
            dst = self.var()
            a = self.get(dst)
            b = 0 if op == 0x0B1A else self.value()
            r = {0x0B17: lambda: a & b, 0x0B18: lambda: a | b, 0x0B19: lambda: a ^ b, 0x0B1A: lambda: ~a,
                 0x0B1B: lambda: s32(a) % s32(b) if b else 0, 0x0B1C: lambda: a >> (b & 31),
                 0x0B1D: lambda: a << (b & 31)}[op]()
            self.set(dst, r)
            return
        if op < 0x0A8C and name and self.generic(name):
            return
        raise Stop("stopped at %04X %s" % (op, name or "(cleo or sampfuncs)"))


def load_library(path):
    with open(path, encoding="utf-8") as f:
        data = json.load(f)
    commands = {}
    for ext in data["extensions"]:
        for c in ext["commands"]:
            if c.get("attrs", {}).get("is_unsupported"):
                continue
            op = int(c["id"], 16)
            if op not in commands or ext["name"] == "default":
                commands[op] = (ext["name"], c)
    return commands


def skip_arg(code, pc):
    t = code[pc]
    pc += 1
    sizes = {1: 4, 2: 2, 3: 2, 4: 1, 5: 2, 6: 4, 7: 6, 8: 6, 9: 8, 0x0A: 2, 0x0B: 2, 0x0C: 6, 0x0D: 6, 0x0F: 16,
             0x10: 2, 0x11: 2, 0x12: 6, 0x13: 6}
    if t == 0x0E:
        return pc + 1 + code[pc], None
    if t not in sizes:
        raise ValueError("bad argument type %02X" % t)
    value = None
    if t == 1:
        value = struct.unpack_from("<i", code, pc)[0]
    return pc + sizes[t], value


# follows the code from its start through every jump, gosub and call; returns the commands met, by opcode
def walk(code, library):
    used = Counter()
    todo = [0]
    seen = set()
    while todo:
        pc = todo.pop()
        while 0 <= pc < len(code) - 1 and pc not in seen:
            seen.add(pc)
            op = struct.unpack_from("<H", code, pc)[0] & 0x7FFF
            entry = library.get(op)
            if not entry:
                used[("?", op)] += 1
                break
            ext, c = entry
            used[(ext, op)] += 1
            pc += 2
            try:
                for param in c.get("input", []) + c.get("output", []):
                    if param["type"] == "arguments":
                        while code[pc] != 0:
                            pc, _ = skip_arg(code, pc)
                        pc += 1
                        continue
                    pc, value = skip_arg(code, pc)
                    if param["type"] == "label" and value is not None and value < 0 and "POINTER" not in c["name"]:
                        todo.append(-value)
            except (ValueError, IndexError, struct.error):
                break
            attrs = c.get("attrs", {})
            if attrs.get("is_segment") or c["name"] in ("RETURN", "TERMINATE_THIS_SCRIPT", "CLEO_RETURN",
                                                         "TERMINATE_THIS_CUSTOM_SCRIPT"):
                break
    return used


def decrypt(path, out_dir, verbose):
    with open(path, "rb") as f:
        code = f.read()
    vm = VM(code, verbose)
    reason = "ran out of steps"
    try:
        for _ in range(MAX_STEPS):
            vm.step()
    except Stop as e:
        reason = str(e)
    except (IndexError, struct.error) as e:
        reason = "error %s" % e

    name = os.path.basename(path)
    changed = sum(1 for a, b in zip(code, vm.code) if a != b)
    print("%s: %d bytes changed, %s at %06X" % (name, changed, reason, vm.command_pc))
    if vm.unknown_reads:
        print("  %d reads outside the script's memory" % vm.unknown_reads)
    if changed and out_dir:
        os.makedirs(out_dir, exist_ok=True)
        base, ext = os.path.splitext(name)
        with open(os.path.join(out_dir, base + ext), "wb") as f:
            f.write(vm.code)
    return vm


def main():
    parser = argparse.ArgumentParser(description="decrypts self-decrypting cleo scripts")
    parser.add_argument("paths", nargs="+")
    parser.add_argument("-o", "--out", default="decrypted", help="output folder (default ./decrypted)")
    parser.add_argument("-l", "--library", help="sanny builder's sa.json, for the commands used")
    parser.add_argument("-v", "--verbose", action="store_true")
    args = parser.parse_args()

    files = []
    for p in args.paths:
        if os.path.isdir(p):
            files += sorted(os.path.join(p, n) for n in os.listdir(p) if n.lower().endswith((".cs", ".cs4", ".cs3")))
        else:
            files.append(p)
    library = load_library(args.library) if args.library else None
    scripts = defaultdict(set)
    for path in files:
        vm = decrypt(path, args.out, args.verbose)
        if library:
            for key in walk(vm.code, library):
                scripts[key].add(os.path.basename(path))

    if library:
        by_ext = defaultdict(list)
        for (ext, op), names in scripts.items():
            by_ext[ext].append((op, names))
        for ext in sorted(by_ext, key=lambda e: (e != "SAMPFUNCS", e)):
            if ext == "default":
                continue
            items = sorted(by_ext[ext], key=lambda i: (-len(i[1]), i[0]))
            print("\n%s: %d commands" % (ext, len(items)))
            for op, names in items:
                name = library[op][1]["name"] if op in library else "unknown"
                print("  %04X %-45s %d scripts" % (op, name, len(names)))


if __name__ == "__main__":
    main()
