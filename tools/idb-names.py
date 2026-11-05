#!/usr/bin/env python3
"""Dumps the address -> name pairs of an IDA .i64 database, without needing IDA.

usage: idb-names.py <database.i64> <output.tsv>

Reads the id0 B-tree ("B-tree v2") directly. Named addresses live in netnodes, under the key
'.' + big endian 64-bit address + 'N', with the name as the value.
"""
import struct
import sys

# the id0 section starts at this offset in databases of this version
ID0 = 0x105


def main():
    path, out = sys.argv[1:3]
    with open(path, "rb") as f:
        data = f.read()
    page_size = struct.unpack_from("<H", data, ID0 + 4)[0]
    pages = struct.unpack_from("<I", data, ID0 + 14)[0]
    names = {}
    for page in range(1, pages + 1):
        base = ID0 + page * page_size
        pointer, count = struct.unpack_from("<IH", data, base)
        key = b""
        for i in range(count):
            if pointer:
                # index page: child page and record offset, with whole keys
                _, rec = struct.unpack_from("<IH", data, base + 6 + i * 6)
                indent = 0
            else:
                indent, _, rec = struct.unpack_from("<HHH", data, base + 6 + i * 6)
            klen = struct.unpack_from("<H", data, base + rec)[0]
            key = key[:indent] + data[base + rec + 2 : base + rec + 2 + klen]
            vlen = struct.unpack_from("<H", data, base + rec + 2 + klen)[0]
            value = data[base + rec + 4 + klen : base + rec + 4 + klen + vlen]
            if len(key) == 10 and key[0] == 0x2e and key[9] == 0x4e:
                names[struct.unpack(">Q", key[1:9])[0]] = value.rstrip(b"\0").decode("latin1")
    with open(out, "w") as f:
        for addr, name in sorted(names.items()):
            f.write(f"{addr:08x}\t{name}\n")
    print(f"{len(names)} names")


main()
