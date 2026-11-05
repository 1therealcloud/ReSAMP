#!/usr/bin/env python3
"""Builds the game from config/link.txt, the link order, and compares it against the original.

usage: build.py [--link-only] [--nonmatching]

The link order is the linker script: the linker concatenates a section's contents in the order objects reach it.

--nonmatching leaves the layout to the linker, so what moves things around still works: the import tables come from
import libraries instead of asm/imports, the header is the linker's own, and there's nothing to compare against.
"""
import glob
import hashlib
import os
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import vc7

ROOT = vc7.ROOT
ORIGINAL = os.path.join(ROOT, "deps", "compact", "gta_sa_compact.exe")
BUILD = os.path.join(ROOT, "build")
OBJ = os.path.join(BUILD, "obj")
OUTPUT = os.path.join(BUILD, "gta_sa.exe")
NONMATCHING_OUTPUT = os.path.join(BUILD, "gta_sa_nonmatching.exe")
HEADER = os.path.join(ROOT, "config", "pe-header.bin")
IMPORT_DEFINITIONS = os.path.join(ROOT, "config", "imports")
SDK_LIBRARIES = ["advapi32.lib", "gdi32.lib", "kernel32.lib", "ole32.lib", "user32.lib", "winmm.lib", "ws2_32.lib"]
LINK_FLAGS = [
    "/NOLOGO", "/SUBSYSTEM:WINDOWS,4.0", "/BASE:0x400000", "/FIXED", "/NODEFAULTLIB", "/OPT:NOREF",
    "/STACK:0x200000", "/HEAP:0x200000", "/FILEALIGN:0x200", "/INCREMENTAL:NO", "/IGNORE:4078",
]
# the linker adds the first underscore
ENTRY = "_CrtMain"
ASSEMBLE_ATTEMPTS = 3


def object_path(path):
    return os.path.join(OBJ, os.path.basename(path)[:-4] + ".obj")


def sources():
    with open(os.path.join(ROOT, "config", "link.txt")) as f:
        return [line.strip() for line in f if line.strip()]


def nonmatching_sources():
    return [path for path in sources() if not path.startswith("imports/")]


def assemble(files):
    stale = []
    for path in files:
        source = os.path.join(ROOT, "asm", path)
        obj = object_path(path)
        if not os.path.exists(obj) or os.path.getmtime(obj) < os.path.getmtime(source):
            stale.append(path)
    print(f"assembling {len(stale)} of {len(files)} files")
    # a fatal error stops the rest of ML's batch, so what's left gets further tries
    for attempt in range(ASSEMBLE_ATTEMPTS):
        if not stale:
            return
        errors = vc7.assemble([os.path.join(ROOT, "asm", path) for path in stale], OBJ)
        stale = [path for path in stale if not os.path.exists(object_path(path))]
    for name, line in errors:
        print(f"{name}({line}): error")
    if stale:
        sys.exit(f"nothing was assembled for {len(stale)} files, the first {stale[0]}")


def link_objects(objects, stem, extra=()):
    """Links objects from build/obj into build/obj/<stem>.exe, with a map next to it."""
    built = os.path.join(OBJ, stem + ".exe")
    if os.path.exists(built):
        os.remove(built)
    with open(os.path.join(OBJ, stem + ".rsp"), "w") as f:
        f.write("\n".join(objects) + "\n")
    arguments = LINK_FLAGS + [f"/ENTRY:{ENTRY}", f"/MAP:{stem}.map", f"/OUT:{stem}.exe", f"@{stem}.rsp", *extra]
    result = vc7.run("LINK.EXE", arguments, OBJ)
    print(result.stdout[-1500:])
    if not os.path.exists(built):
        sys.exit("link failed")
    return built


def object_names(files):
    return [os.path.basename(path)[:-4] + ".obj" for path in files]


def link(files):
    built = link_objects(object_names(files), "gta_sa")
    subprocess.run(
        [sys.executable, os.path.join(ROOT, "tools", "fix-pe-header.py"), built, HEADER, OUTPUT], check=True
    )


def import_libraries():
    """Makes import libraries for the DLLs no SDK has, and returns what to link against."""
    libraries = []
    for path in sorted(glob.glob(os.path.join(IMPORT_DEFINITIONS, "*.def"))):
        library = os.path.basename(path)[:-4] + ".lib"
        vc7.run("LIB.EXE", ["/NOLOGO", "/MACHINE:X86", f"/DEF:{vc7.winpath(path)}", f"/OUT:{library}"], OBJ)
        if not os.path.exists(os.path.join(OBJ, library)):
            sys.exit(f"no import library for {path}")
        libraries.append(library)
    return libraries + SDK_LIBRARIES


def link_nonmatching(objects, output):
    sdk = vc7.winpath(os.path.join(vc7.VC7, "PLATFORMSDK", "lib"))
    extra = [f"/LIBPATH:{sdk}"] + import_libraries()
    built = link_objects(objects, os.path.basename(output)[:-4], extra)
    shutil.copyfile(built, output)
    return output


def compare():
    with open(os.path.join(ROOT, "config", "gta_sa.sha256")) as f:
        want = f.read().strip()
    with open(OUTPUT, "rb") as f:
        got = f.read()
    if hashlib.sha256(got).hexdigest() == want:
        print("matches")
        return
    print(f"doesn't match, sha256 {hashlib.sha256(got).hexdigest()}")
    # the original isn't needed to build, it only tells where the difference is
    if os.path.exists(ORIGINAL):
        with open(ORIGINAL, "rb") as f:
            original = f.read()
        print(f"size {len(got)}, expected {len(original)}")
        different = [i for i in range(min(len(original), len(got))) if original[i] != got[i]]
        print(f"{len(different)} bytes differ, the first at file offsets {[hex(i) for i in different[:8]]}")
    sys.exit(1)


def main():
    nonmatching = "--nonmatching" in sys.argv
    files = nonmatching_sources() if nonmatching else sources()
    if "--link-only" not in sys.argv:
        assemble(files)
    if nonmatching:
        print(f"built {link_nonmatching(object_names(files), NONMATCHING_OUTPUT)}")
    else:
        link(files)
        compare()


if __name__ == "__main__":
    main()
