#!/usr/bin/env python3
"""Combine a split Qualcomm PIL image (foo.mdt + foo.bNN) into a single foo.mbn
that the mainline qcom-venus driver can load (qcom/vpu-1.0/venus.mbn)."""
import struct, sys, os

def main(out, mdt):
    base = mdt[:-4]
    data = open(mdt, 'rb').read()
    is64 = data[4] == 2
    if is64:
        e_phoff, = struct.unpack_from('<Q', data, 0x20)
        e_phentsize, e_phnum = struct.unpack_from('<HH', data, 0x36)
    else:
        e_phoff, = struct.unpack_from('<I', data, 0x1c)
        e_phentsize, e_phnum = struct.unpack_from('<HH', data, 0x2a)
    img = bytearray(data)
    for i in range(e_phnum):
        off = e_phoff + i * e_phentsize
        if is64:
            p_type, p_flags, p_offset, _, _, p_filesz = struct.unpack_from('<IIQQQQ', data, off)
        else:
            p_type, p_offset, _, _, p_filesz = struct.unpack_from('<IIIII', data, off)
        if p_filesz == 0:
            continue
        seg = '%s.b%02d' % (base, i)
        if not os.path.exists(seg):
            if p_offset + p_filesz <= len(data):
                continue
            sys.exit('missing ' + seg)
        blob = open(seg, 'rb').read()
        if len(img) < p_offset + len(blob):
            img.extend(b'\0' * (p_offset + len(blob) - len(img)))
        img[p_offset:p_offset + len(blob)] = blob
    open(out, 'wb').write(img)
    print('wrote', out, len(img))

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
