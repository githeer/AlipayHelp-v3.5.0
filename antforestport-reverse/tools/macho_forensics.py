#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Mach-O / fat binary read-only forensics extractor.

Extracts: header, load commands, segments, sections, symbol table,
Objective-C class/method/protocol metadata, and string literals.
No execution, no network, no modification of the target.
"""
import json
import struct
import sys
from pathlib import Path

# ---- Mach-O constants ----
FAT_MAGIC, FAT_CIGAM = 0xCAFEBABE, 0xBEBAFECA
FAT_MAGIC_64, FAT_CIGAM_64 = 0xCAFEBABF, 0xBFBAFECA
MH_MAGIC, MH_CIGAM = 0xFEEDFACE, 0xCEFAEDFE
MH_MAGIC_64, MH_CIGAM_64 = 0xFEEDFACF, 0xCFFAEDFE

LC_SEGMENT_64 = 0x19
LC_SYMTAB = 0x02
LC_DYSYMTAB = 0x0B
LC_LOAD_DYLIB = 0x0C
LC_ID_DYLIB = 0x0D
LC_UUID = 0x1B
LC_CODE_SIGNATURE = 0x1D
LC_ENCRYPTION_INFO_64 = 0x2C
LC_VERSION_MIN_IPHONEOS = 0x25
LC_BUILD_VERSION = 0x32
LC_RPATH = 0x8000001C
LC_LOAD_WEAK_DYLIB = 0x80000018
LC_REEXPORT_DYLIB = 0x8000001F
LC_LAZY_LOAD_DYLIB = 0x20
LC_LOAD_UPWARD_DYLIB = 0x80000023

LC_NAMES = {
    LC_SEGMENT_64: "LC_SEGMENT_64", LC_SYMTAB: "LC_SYMTAB",
    LC_DYSYMTAB: "LC_DYSYMTAB", LC_LOAD_DYLIB: "LC_LOAD_DYLIB",
    LC_ID_DYLIB: "LC_ID_DYLIB", LC_UUID: "LC_UUID",
    LC_CODE_SIGNATURE: "LC_CODE_SIGNATURE",
    LC_ENCRYPTION_INFO_64: "LC_ENCRYPTION_INFO_64",
    LC_VERSION_MIN_IPHONEOS: "LC_VERSION_MIN_IPHONEOS",
    LC_BUILD_VERSION: "LC_BUILD_VERSION", LC_RPATH: "LC_RPATH",
    LC_LOAD_WEAK_DYLIB: "LC_LOAD_WEAK_DYLIB",
    LC_REEXPORT_DYLIB: "LC_REEXPORT_DYLIB",
    LC_LAZY_LOAD_DYLIB: "LC_LAZY_LOAD_DYLIB",
    LC_LOAD_UPWARD_DYLIB: "LC_LOAD_UPWARD_DYLIB",
}

CPU_NAMES = {
    0x0100000C: "arm64", 0x0200000C: "arm64e",
    0x0000000C: "arm", 0x01000007: "x86_64",
}

N_STAB, N_PEXT, N_TYPE, N_EXT = 0xE0, 0x10, 0x0E, 0x01
N_SECT = 0x0E
N_TYPE_NAMES = {0x0: "UNDF", 0x2: "ABS", 0xC: "PBUD", 0xA: "INDR", 0xE: "SECT"}


def read_at(data, off, fmt):
    size = struct.calcsize(fmt)
    if off < 0 or off + size > len(data):
        raise ValueError(f"read out of range: off={off} fmt={fmt} filesize={len(data)}")
    return struct.unpack_from(fmt, data, off)


def cstr(data, off, maxlen=4096):
    if off is None or off < 0 or off >= len(data):
        return ""
    end = data.find(b"\x00", off, min(len(data), off + maxlen))
    if end < 0:
        end = min(len(data), off + maxlen)
    raw = data[off:end]
    return raw.decode("utf-8", errors="replace")


def all_cstrings(data, minlen=4):
    out, start, n = [], None, len(data)
    for i in range(n):
        if data[i] == 0:
            if start is not None and i - start >= minlen:
                out.append((start, data[start:i].decode("utf-8", errors="replace")))
            start = None
        elif start is None:
            start = i
    return out


def parse_macho(data, base=0, slice_label=""):
    """Parse one thin Mach-O slice at absolute offset `base`."""
    magic_be = read_at(data, base, ">I")[0]
    if magic_be == MH_MAGIC_64:
        endian, is64 = ">", True
    elif magic_be == MH_CIGAM_64:
        endian, is64 = "<", True
    elif magic_be == MH_MAGIC:
        endian, is64 = ">", False
    elif magic_be == MH_CIGAM:
        endian, is64 = "<", False
    else:
        raise ValueError(f"not a Mach-O slice at {base}: magic={magic_be:#x}")

    H = endian
    if is64:
        (magic, cputype, cpusubtype, filetype, ncmds, sizeofcmds, flags,
         reserved) = read_at(data, base, H + "IiiIIIII")
        hdr_size = 32
    else:
        (magic, cputype, cpusubtype, filetype, ncmds, sizeofcmds,
         flags) = read_at(data, base, H + "IiiIIII")
        reserved = 0
        hdr_size = 28

    result = {
        "label": slice_label,
        "is64": is64,
        "endian": endian,
        "magic": hex(magic),
        "cputype": cputype,
        "cputype_name": CPU_NAMES.get(cputype & 0xFFFFFFFF, hex(cputype)),
        "cpusubtype": hex(cpusubtype & 0xFFFFFFFF),
        "filetype": filetype,
        "ncmds": ncmds,
        "sizeofcmds": sizeofcmds,
        "flags": hex(flags),
        "reserved": reserved,
        "load_commands": [],
        "segments": [],
        "sections": [],
        "linked_dylibs": [],
        "rpaths": [],
        "symbols": [],
        "objc": {},
        "strings_by_section": {},
        "encryption": None,
        "code_signature": None,
    }

    sec_map = {}   # ordinal -> section dict (1-based, matches n_sect)
    symtab = None
    cmd_off = base + hdr_size
    cmd_end = cmd_off + sizeofcmds

    for _ in range(ncmds):
        if cmd_off + 8 > cmd_end:
            break
        cmd, cmdsize = read_at(data, cmd_off, H + "II")
        if cmdsize < 8 or cmd_off + cmdsize > cmd_end:
            break
        lc = {"cmd": hex(cmd), "name": LC_NAMES.get(cmd, f"0x{cmd:x}"),
              "cmdsize": cmdsize, "offset": cmd_off - base}
        result["load_commands"].append(lc)

        if cmd == LC_SEGMENT_64 and is64:
            (segname_raw, vmaddr, vmsize, fileoff, filesize, maxprot,
             initprot, nsects, segflags) = read_at(data, cmd_off + 8, H + "16sQQQQiiII")
            segname = segname_raw.rstrip(b"\x00").decode("ascii", errors="replace")
            seg = {"name": segname, "vmaddr": hex(vmaddr), "vmsize": vmsize,
                   "fileoff": fileoff, "filesize": filesize,
                   "maxprot": maxprot, "initprot": initprot,
                   "nsects": nsects, "flags": hex(segflags)}
            result["segments"].append(seg)
            so = cmd_off + 72
            for si in range(nsects):
                (sectname_raw, segname2_raw, addr, size, offset, align,
                 reloff, nreloc, sflags, res1, res2, res3) = read_at(
                    data, so, H + "16s16sQQIIIIIIII")
                sect = {
                    "sectname": sectname_raw.rstrip(b"\x00").decode("ascii", errors="replace"),
                    "segname": segname2_raw.rstrip(b"\x00").decode("ascii", errors="replace"),
                    "addr": addr, "size": size, "offset": offset, "align": align,
                    "reloff": reloff, "nreloc": nreloc, "flags": hex(sflags),
                    "reserved1": res1, "reserved2": res2, "reserved3": res3,
                }
                result["sections"].append(sect)
                sec_map[len(sec_map) + 1] = sect
                so += 80

        elif cmd == LC_SYMTAB:
            symoff, nsyms, stroff, strsize = read_at(data, cmd_off + 8, H + "IIII")
            symtab = {"symoff": symoff, "nsyms": nsyms,
                      "stroff": stroff, "strsize": strsize}
            lc.update(symtab)

        elif cmd in (LC_LOAD_DYLIB, LC_LOAD_WEAK_DYLIB, LC_REEXPORT_DYLIB,
                     LC_LAZY_LOAD_DYLIB, LC_LOAD_UPWARD_DYLIB, LC_ID_DYLIB):
            name_off = read_at(data, cmd_off + 8, H + "I")[0]
            name = cstr(data, cmd_off + name_off)
            entry = {"kind": LC_NAMES[cmd], "name": name}
            if cmd == LC_ID_DYLIB:
                result["install_name"] = name
            else:
                result["linked_dylibs"].append(entry)
            lc["name"] = name

        elif cmd == LC_RPATH:
            p = read_at(data, cmd_off + 8, H + "I")[0]
            result["rpaths"].append(cstr(data, cmd_off + p))
            lc["path"] = result["rpaths"][-1]

        elif cmd == LC_UUID:
            lc["uuid"] = data[cmd_off + 8:cmd_off + 24].hex()

        elif cmd == LC_CODE_SIGNATURE:
            off, size = read_at(data, cmd_off + 8, H + "II")
            result["code_signature"] = {"offset": off, "size": size}
            lc["offset_cs"] = off
            lc["size_cs"] = size

        elif cmd == LC_ENCRYPTION_INFO_64:
            off, size, cryptid, pad = read_at(data, cmd_off + 8, H + "IIII")
            result["encryption"] = {"offset": off, "size": size, "cryptid": cryptid}
            lc["cryptid"] = cryptid

        elif cmd in (LC_BUILD_VERSION, LC_VERSION_MIN_IPHONEOS):
            lc["raw"] = data[cmd_off + 8:cmd_off + cmdsize].hex()

        cmd_off += cmdsize

    # ---- symbols ----
    if symtab:
        seen = {}
        for i in range(symtab["nsyms"]):
            off = symtab["symoff"] + i * 16
            strx, ntype, nsect, ndesc, nvalue = read_at(data, off, H + "IBBHQ")
            name = cstr(data, symtab["stroff"] + strx) if strx else ""
            typ = N_TYPE_NAMES.get(ntype & N_TYPE, "?")
            sym = {"name": name, "type": typ, "n_sect": nsect,
                   "desc": hex(ndesc), "value": hex(nvalue),
                   "external": bool(ntype & N_EXT), "private": bool(ntype & N_PEXT)}
            result["symbols"].append(sym)
            if name:
                seen.setdefault(name, []).append(sym)
        result["symbol_names_unique"] = sorted(seen.keys())
        result["symbol_duplicate_groups"] = {
            k: len(v) for k, v in seen.items() if len(v) > 1
        }

    # ---- string literals per section ----
    def sec_slice(sect):
        return data[sect["offset"]:sect["offset"] + sect["size"]]

    for sect in result["sections"]:
        sn = sect["sectname"]
        if sn in ("__cstring", "__objc_classname", "__objc_methname",
                  "__objc_methtype", "__objc_typeencoding"):
            strs = [s for _, s in all_cstrings(sec_slice(sect), minlen=1)]
            result["strings_by_section"][sn] = strs

    # ---- Objective-C metadata ----
    objc = result["objc"]
    by_sec = {}
    for sect in result["sections"]:
        by_sec.setdefault(sect["sectname"], sect)

    for key in ("__objc_classlist", "__objc_catlist", "__objc_protolist",
                "__objc_nlclslist", "__objc_nlcatlist"):
        sect = by_sec.get(key)
        if not sect:
            continue
        ptrs = []
        raw = sec_slice(sect)
        for i in range(0, len(raw) - 7, 8):
            ptrs.append(read_at(raw, i, H + "Q")[0])
        objc[key] = [hex(p) for p in ptrs]
        objc[key + "_count"] = len(ptrs)

    for key in ("__objc_classname", "__objc_methname", "__objc_methtype",
                "__objc_selrefs", "__objc_const", "__objc_data"):
        sect = by_sec.get(key)
        if sect:
            objc[key + "_info"] = {"addr": hex(sect["addr"]),
                                   "size": sect["size"],
                                   "offset": sect["offset"]}

    return result


def main():
    if len(sys.argv) < 2:
        print("usage: macho_forensics.py <target> [out.json]", file=sys.stderr)
        return 2
    target = Path(sys.argv[1]).resolve()
    data = target.read_bytes()
    out = {"file": str(target), "file_size": len(data), "format": None, "slices": []}

    magic = read_at(data, 0, ">I")[0]
    if magic in (FAT_MAGIC, FAT_MAGIC_64):
        endian, is64 = ">", magic == FAT_MAGIC_64
        nfat = read_at(data, 4, endian + "I")[0]
        out["format"] = "fat64" if is64 else "fat32"
        out["nfat_arch"] = nfat
        entry_fmt = endian + ("iiQQII" if is64 else "iiIII")
        entry_size = struct.calcsize(entry_fmt)
        for i in range(nfat):
            ct, cs, off, size, align = read_at(data, 8 + i * entry_size, entry_fmt)
            if is64:
                reserved = read_at(data, 8 + i * entry_size + 28, endian + "I")[0]
            else:
                reserved = None
            label = CPU_NAMES.get(ct & 0xFFFFFFFF, hex(ct))
            # arm64e uses cpusubtype 0x80000002 (with capability bits)
            if (ct & 0xFFFFFFFF) == 0x0100000C and (cs & 0x00FFFFFF) == 2:
                label = "arm64e"
            elif cs & 0xFF:
                label += f".sub{custom_str(cs & 0xFF)}"
            sl = parse_macho(data[off:off + size], 0, label)
            sl["slice_offset"] = off
            sl["slice_size"] = size
            sl["slice_align"] = align
            out["slices"].append(sl)
    else:
        out["format"] = "thin"
        out["slices"].append(parse_macho(data, 0, "thin"))

    dest = Path(sys.argv[2]) if len(sys.argv) > 2 else Path("macho-report.json")
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")

    print(f"[+] wrote {dest}")
    print(f"[+] input={out['file']} size={out['file_size']} format={out['format']}")
    for sl in out["slices"]:
        print(f"    slice={sl['label']} cpu={sl['cputype_name']} "
              f"subtype={sl['cpusubtype']} filetype={sl['filetype']} "
              f"ncmds={sl['ncmds']} sections={len(sl['sections'])} "
              f"symbols={len(sl['symbols'])}")
    return 0


def custom_str(v):
    return hex(v)


if __name__ == "__main__":
    sys.exit(main())
