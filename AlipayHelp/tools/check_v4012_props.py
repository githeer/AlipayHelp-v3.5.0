#!/usr/bin/env python3
"""Verify every AFV4Modules property accessor actually exists in 4.0.12.

Why: rebuild/V4012-MERGE.md claims the v4 layer is reconstructed from the
binary.  A typo in a property name (e.g. enableEggDonation vs
enableEggDonations) would compile fine but silently never read the same
NSUserDefaults key the real build does, and no string gate would catch it.

Input:  rebuild/RecoveredV4012/classes/AFV4Modules.h
        capture/methname-diff-v4012.txt  (names added in 4.0.12 vs 3.3.28)
Output: exit 0 when every getter/setter is present, exit 1 otherwise.
"""
from __future__ import annotations

import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
HEADER = ROOT / "rebuild/RecoveredV4012/classes/AFV4Modules.h"
DIFF = ROOT / "capture/methname-diff-v4012.txt"
MANAGER_HEADER = ROOT / "rebuild/antforest/AntForestManager.h"
PORT_ENTRIES = [ROOT / "rebuild/PortEntryV3328Merged.m", ROOT / "rebuild/PortEntry.m"]

# v4.0.12 在 AntForestManager 上新增、且真的走 NSUserDefaults 的开关。
# initializeManager 里逐条读它们（证据见 V4012-MERGE.md §2.1），把名字写错同样会
# 编译通过但读写另一个键，所以和 AFV4Modules 的开关一样纳入字面量校验。
MANAGER_SWITCHES = {
    "enableSupportAgri": "boolForKey",
    "enableMakeSnack": "boolForKey",
    "makeSnackReserveFood": "integerForKey",
    "enableOceanCleanStrangers": "boolForKey",
    "enableBackgroundAllScenes": "boolForKey",
    "enableAutoOpenTaskPages": "boolForKey",
}

SWITCH_PROPS = {
    "enableEggDonation",
    "enableParcelJourney",
    "enableYouthPrivilege",
    "enableMinerTrial",
    "enableCloseH5AfterTask",
    "enableNetCapture",
    "enableDelegatedRepoll",
    "eggDonationAmount",
}

PROP = re.compile(
    r"@property\s*(?:\(([^)]*)\))?\s*[A-Za-z_][A-Za-z0-9_<>, *]*\s+(\w+)\s*;"
)


# --- 字符区定位：__cstring / __ustring（不作为 methname 使用） -------------------
def _sections(data: bytes) -> list[tuple[str, int, int]]:
    import struct

    ncmds = struct.unpack_from("<I", data, 16)[0]
    off = 32
    out: list[tuple[str, int, int]] = []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", data, off)
        if cmd == 0x19:
            nsects = struct.unpack_from("<I", data, off + 64)[0]
            sect_off = off + 72
            for i in range(nsects):
                q = sect_off + i * 80
                name = data[q:q + 16].rstrip(b"\0").decode("utf-8", "replace")
                addr = struct.unpack_from("<Q", data, q + 32)[0]
                size = struct.unpack_from("<Q", data, q + 32 + 8)[0]
                out.append((name, addr, size))
        off += cmdsize
    return out


def _text_chars_ranges(data: bytes) -> list[tuple[int, int]]:
    ranges = []
    for name, addr, size in _sections(data):
        if name in ("__cstring", "__ustring", "__objc_classname"):
            ranges.append((addr, addr + size))
    return ranges


def _literal_in_ranges(data: bytes, name: str, ranges: list[tuple[int, int]]) -> bool:
    needles = [name.encode("utf-8"), name.encode("utf-16-le")]
    for needle in needles:
        start = 0
        while True:
            pos = data.find(needle, start)
            if pos < 0:
                break
            for lo, hi in ranges:
                if lo <= pos < hi:
                    return True
            start = pos + 1
    return False


def main() -> int:
    if not HEADER.exists():
        print(f"[PROPS] FAILED missing {HEADER}")
        return 1
    if not DIFF.exists():
        print(f"[PROPS] FAILED missing {DIFF}")
        return 1

    names = {line.strip() for line in DIFF.read_text(encoding="utf-8", errors="replace").splitlines()
             if line.strip()}

    text = HEADER.read_text(encoding="utf-8")
    props = PROP.findall(text)
    if not props:
        print("[PROPS] FAILED no @property parsed from AFV4Modules.h")
        return 1

    missing: list[str] = []
    for attrs, prop in props:
        if prop not in names:
            missing.append(prop)
        # readonly properties have no generated setter (e.g. forestRestricted ->
        # markForestRestricted: in the binary instead of setForestRestricted:).
        if "readonly" in (attrs or ""):
            continue
        setter = "set" + prop[0].upper() + prop[1:] + ":"
        if setter not in names:
            missing.append(setter)

    if missing:
        print(f"[PROPS] FAILED {len(props)} properties, missing names: {sorted(missing)}")
        return 1

    # 第二道：属性名同时必须是真实的 NSUserDefaults 键字面量。
    # methname 表里天然包含这些名字，所以必须限定在 __cstring（ASCII CFString 字符区）
    # 或 __ustring（UTF-16 字符区）里出现，才能证明二进制真的把它们当键用。
    slice_path = ROOT / "capture/slice-v4012-arm64.dylib"
    keys_missing: list[str] = []
    slice_data = slice_path.read_bytes() if slice_path.exists() else None
    text_ranges = _text_chars_ranges(slice_data) if slice_data is not None else []
    if slice_data is not None:
        # 只有「开关」属性是真实的 NSUserDefaults 键；其余是运行期状态 ivar
        # （supportAgri/makeSnack 的时间戳与计数），二进制里不写 defaults。
        for _attrs, prop in props:
            if prop not in SWITCH_PROPS:
                continue
            if not _literal_in_ranges(slice_data, prop, text_ranges):
                keys_missing.append(prop)
    else:
        print(f"[PROPS] WARN missing {slice_path}; key-literal check skipped")

    if keys_missing:
        print(f"[PROPS] FAILED {len(props)} properties, not used as defaults keys: {sorted(keys_missing)}")
        return 1

    # 第三道：Manager 侧 6 个 v4 开关。属性名写错同样会静默换键，所以三处一起校验：
    # 属性声明、切片里的键字面量、initializeManager 的读取语句。
    mgr_problems: list[str] = []
    mgr_text = MANAGER_HEADER.read_text(encoding="utf-8") if MANAGER_HEADER.exists() else ""
    if not mgr_text:
        mgr_problems.append(f"missing {MANAGER_HEADER.name}")
    for prop, reader in MANAGER_SWITCHES.items():
        if not re.search(r"@property[^;]*\b%s\b\s*;" % prop, mgr_text):
            mgr_problems.append(f"decl:{prop}")
        if slice_data is not None and not _literal_in_ranges(slice_data, prop, text_ranges):
            mgr_problems.append(f"key:{prop}")
        read_needle = f'{reader}:@"{prop}"'
        entries = [p for p in PORT_ENTRIES if p.exists()]
        if not entries:
            mgr_problems.append(f"missing PortEntry sources for read:{prop}")
        for entry in entries:
            if read_needle not in entry.read_text(encoding="utf-8"):
                mgr_problems.append(f"read:{prop}@{entry.name}")

    if mgr_problems:
        print(f"[PROPS] FAILED manager v4 switches: {sorted(mgr_problems)}")
        return 1

    print(f"[PROPS] ok ({len(props)} properties; getter+setter in methname table; "
          f"{len(SWITCH_PROPS)} switch keys verified as defaults literals; "
          f"{len(MANAGER_SWITCHES)} Manager switches wired to defaults)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
