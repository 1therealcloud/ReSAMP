#!/usr/bin/env python3
"""Gives a linked executable the headers of the reference one, which no linker option can produce.

usage: fix-pe-header.py <linked.exe> <reference.exe> <output.exe>

The reference was altered after it was linked, so this:
- drops the Rich header by moving the PE header to the end of the DOS stub
- copies what follows the section table, leftover section headers of the protected executable
- copies the timestamp and checksum, as neither can come from a new link (the checksum isn't valid for the file)
"""
import struct
import sys

PE_OFFSET = 0x80


def layout(data):
    pe = struct.unpack_from("<I", data, 0x3c)[0]
    sections, _, _, _, optional = struct.unpack_from("<HIIIH", data, pe + 6)
    headers_end = pe + 24 + optional + sections * 40
    size_of_headers = struct.unpack_from("<I", data, pe + 24 + 60)[0]
    return pe, headers_end, size_of_headers


def main():
    linked, reference, output = sys.argv[1:4]
    with open(linked, "rb") as f:
        data = bytearray(f.read())
    with open(reference, "rb") as f:
        ref = f.read()

    pe, end, size = layout(data)
    ref_pe, ref_end, ref_size = layout(ref)
    if size != ref_size:
        sys.exit(f"SizeOfHeaders differs: {size:#x}, reference {ref_size:#x}")

    headers = data[pe:end]
    data[PE_OFFSET:size] = bytes(size - PE_OFFSET)
    data[PE_OFFSET : PE_OFFSET + len(headers)] = headers
    data[ref_end:size] = ref[ref_end:size]
    struct.pack_into("<I", data, 0x3c, PE_OFFSET)
    data[PE_OFFSET + 8 : PE_OFFSET + 12] = ref[ref_pe + 8 : ref_pe + 12]
    data[PE_OFFSET + 24 + 64 : PE_OFFSET + 24 + 68] = ref[ref_pe + 24 + 64 : ref_pe + 24 + 68]

    with open(output, "wb") as f:
        f.write(data)


main()
