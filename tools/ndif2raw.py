#!/usr/bin/env python3
"""Turn a Disk Copy 6 image (NDIF, compressed or not) into a raw disk image.

Usage:  ./ndif2raw.py IMAGE OUTPUT

macOS can't read these any more.  The list of blocks is in the image's resource fork,
so run this on macOS, on a file that still has it.  Only the sizes are checked.
"""
import struct
import sys


def find_resource(fork, wanted):
    data, res_map = struct.unpack('>2I', fork[:8])
    types = res_map + struct.unpack('>H', fork[res_map + 24:res_map + 26])[0]
    for i in range(struct.unpack('>H', fork[types:types + 2])[0] + 1):
        kind, _, refs = struct.unpack('>4s2H', fork[types + 2 + 8 * i:types + 10 + 8 * i])
        if kind == wanted:
            ref = types + refs
            at = data + int.from_bytes(fork[ref + 5:ref + 8], 'big')
            size = struct.unpack('>I', fork[at:at + 4])[0]
            return fork[at + 4:at + 4 + size]
    sys.exit("ERROR: no '%s' resource: not a Disk Copy 6 image" % wanted.decode())


def expand_adc(packed):
    """Apple Data Compression: runs of bytes, and copies of earlier ones."""
    out, i = bytearray(), 0
    while i < len(packed):
        code = packed[i]
        if code & 0x80:
            size = (code & 0x7F) + 1
            out += packed[i + 1:i + 1 + size]
            i += 1 + size
            continue
        if code & 0x40:
            size, back = (code & 0x3F) + 4, packed[i + 1] << 8 | packed[i + 2]
            i += 3
        else:
            size, back = (code >> 2) + 3, (code & 3) << 8 | packed[i + 1]
            i += 2
        for _ in range(size):
            out.append(out[-1 - back])
    return bytes(out)


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    with open(sys.argv[1], 'rb') as f:
        packed = f.read()
    with open(sys.argv[1] + '/..namedfork/rsrc', 'rb') as f:
        table = find_resource(f.read(), b'bcem')
    # The next long is a checksum of 28 bits, which isn't documented: it is not checked
    blocks, _, start = struct.unpack('>3I', table[68:80])
    count = struct.unpack('>I', table[124:128])[0]
    chunks = [struct.unpack('>3I', table[128 + 12 * i:140 + 12 * i]) for i in range(count)]
    disk = bytearray()
    for (head, offset, size), after in zip(chunks, chunks[1:]):
        kind, wanted = head & 0xFF, ((after[0] >> 8) - (head >> 8)) * 512
        part = packed[start + offset:start + offset + size]
        if kind == 0:
            part = bytes(wanted)
        elif kind == 0x83:
            part = expand_adc(part)
        elif kind != 2:
            sys.exit('ERROR: compression $%02X is not supported' % kind)
        if len(part) != wanted:
            sys.exit('ERROR: %d bytes instead of %d' % (len(part), wanted))
        disk += part
    if len(disk) != blocks * 512:
        sys.exit('ERROR: %d blocks instead of %d' % (len(disk) // 512, blocks))
    with open(sys.argv[2], 'wb') as f:
        f.write(disk)
    print('Done: %s, %dK' % (sys.argv[2], blocks // 2))


main()
