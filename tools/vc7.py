"""Runs the VS.NET 2002 toolchain from deps/: directly on Windows, through wine elsewhere."""
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
VC7 = os.path.join(ROOT, "deps", "vc7")
WINDOWS = sys.platform == "win32"


def winpath(path):
    if WINDOWS:
        return path
    return "Z:" + os.path.abspath(path).replace("/", "\\")


def env():
    e = dict(os.environ)
    include = [os.path.join(VC7, "INCLUDE"), os.path.join(VC7, "PLATFORMSDK", "Include")]
    lib = [os.path.join(VC7, "LIB"), os.path.join(VC7, "PLATFORMSDK", "lib")]
    e["INCLUDE"] = ";".join(winpath(p) for p in include)
    e["LIB"] = ";".join(winpath(p) for p in lib)
    if not WINDOWS:
        e["WINEPREFIX"] = os.path.join(ROOT, "deps", "wine")
        e["WINEDEBUG"] = "-all"
        e["WINEDLLOVERRIDES"] = "mscoree,mshtml="
    return e


def run(tool, args, cwd):
    command = [os.path.join(VC7, "BIN", tool)] + args
    if not WINDOWS:
        command.insert(0, "wine")
    return subprocess.run(command, cwd=cwd, env=env(), capture_output=True, text=True, errors="replace")


def assemble(sources, output, batch=150, jobs=20):
    """Assembles files into output, in batches as ML takes many on one command line. Returns (stem, line) errors."""
    import concurrent.futures
    import re

    os.makedirs(output, exist_ok=True)

    def one(chunk):
        args = ["/nologo", "/c", "/coff", "/Cp"] + [os.path.relpath(s, output).replace("/", "\\") for s in chunk]
        return run("ML.EXE", args, output).stdout

    errors = []
    chunks = [sources[i : i + batch] for i in range(0, len(sources), batch)]
    with concurrent.futures.ThreadPoolExecutor(jobs) as pool:
        for out in pool.map(one, chunks):
            for name, line in re.findall(r"([^\\/\s(]+)\.asm\((\d+)\) : (?:fatal )?error", out):
                errors.append((name, int(line)))
            if "Internal Assembler Error" in out:
                errors.append(("ML", 0))
    return errors
