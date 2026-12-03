import struct, sys

P = r"E:\Downloads\AntForestTrollFools-main\main\AntForestPort-v4.0.12-ci.dylib"
data = open(P, "rb").read()
magic, nfat = struct.unpack(">II", data[:8])
assert magic == 0xCAFEBABE, hex(magic)
offset = None
for i in range(nfat):
    cpu, sub, off, size, align = struct.unpack(">5I", data[8+i*20:28+i*20])
    if cpu == 0x100000C:  # arm64
        offset = off
sl = data[offset:]
assert struct.unpack("<I", sl[:4])[0] == 0xFEEDFACF
ncmds = struct.unpack("<I", sl[16:20])[0]
p = 32
segs = {}
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack("<II", sl[p:p+8])
    if cmd == 0x19:
        name = sl[p+8:p+24].split(b"\x00")[0].decode()
        va, vsz, fo, fs = struct.unpack("<QQQQ", sl[p+24:p+56])
        segs[name] = (va, vsz, fo, fs)
    p += cmdsz
def va2off(va):
    for n,(sva,vsz,fo,fs) in segs.items():
        if sva <= va < sva+vsz:
            return fo + (va - sva)
    return None
def cf(va):
    o = va2off(va)
    if o is None: return None
    # struct __cfstring: isa(8) flags(8) str(8)
    ptr = struct.unpack("<Q", sl[o+16:o+24])[0]
    so = va2off(ptr)
    if so is None: return None
    end = sl.find(b"\x00", so)
    return sl[so:end].decode("utf-8", "replace")
for x in sys.argv[1:]:
    va = int(x, 16)
    print(hex(va), repr(cf(va)))
