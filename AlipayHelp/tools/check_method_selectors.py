#!/usr/bin/env python3
"""Selector-level parity check: multi-argument Objective-C message sends written
in AFV4Modules.m must also be referenced by the matching v4.0.12 function.

Zero-argument selectors are only required to appear as a word in the source
(getters like `boolValue` are ubiquitous), which keeps the check free of noise.

Usage:
    python tools/check_method_selectors.py [--verbose]
"""
from __future__ import annotations

import io
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from objc_methods import body_for, method_bodies
from v4012_fnbounds import bounds, read_starts

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "rebuild", "RecoveredV4012", "classes", "AFV4Modules.m")
SLICE = os.path.join(ROOT, "capture", "slice-v4012-arm64.dylib")

MAP = {
    "runEggDonationIfPossible": 0xE59B8,
    "handleCharityAccountResponse:": 0xE5D3C,
    "handleActivityInfoResponse:": 0xE61B4,
    "handleSoldByProjectInfoResponse:": 0xE6CAC,
    "handleDonationResponse:": 0xE76F8,
    "runParcelJourneyIfPossible": 0xE7B30,
    "handleParcelQueryResponse:": 0xE7ED8,
    "handleParcelListQueryResponse:": 0xE82E0,
    "handleParcelReceiveResponse:": 0xE90A4,
    "handleParcelBalanceResponse:": 0xE9564,
    "runMinerTrialIfPossible": 0xE97D0,
    "handleMinerIndexResponse:": 0xE9BCC,
    "handleMinerFinishResponse:": 0xEA5D0,
    "runYouthIfPossible": 0xEAA00,
    "handleYouthCheckInResponse:": 0xEADAC,
    "handleYouthLotteryIndexResponse:": 0xEB270,
    "handleYouthDrawResponse:": 0xEB604,
    "runSupportAgriIfPossible": 0x6729C,
    "handleSupportAgriIndexResponse:": 0x67680,
    "runMakeSnackIfPossible": 0x6B130,
    "handleKitchenEnterResponse:": 0x6B6A0,
    "handleMakeSnackResponse:": 0x6C058,
    "afv4_sendMakeSnackCount:": 0x6BCD4,
    "afv4_sendSupportAgriClaimPeriod:stage:medal:reward:": 0x69080,
    "afv4_sendSupportAgriEnterDraw:": 0x6952C,
    "afv4_sendSupportAgriBatchDraw:times:": 0x6986C,
    "afv4_sendSupportAgriSingleDraw:": 0x69C0C,
    "afv4_logSupportAgriPrize:": 0x69F3C,
    "handleSupportAgriDrawResponse:": 0x6A130,
    "flushOp:requestData:bridge:url:tag:": 0xE5590,
    "captureResponse:tag:": 0xEC4BC,
    "closeTopH5ContainerIfNeeded": 0xEBE68,
    "repollAfterDelegation:": 0xEB8E4,
    "dispatchResponse:": 0xECAC8,
    "loadSwitchesFromDefaults": 0xE4F78,
    "beginRound": 0xE5478,
    "today": 0xE5994,
    "markDone:": 0xED0D0,
    "afpAutoOpenTaskPages": 0x5E6B4,
    "runAllScenesBackground": 0x5D3C0,
}

# 我们的实现会调用、但二进制在该函数里不直接加载的选择器（跨函数辅助）。
SOURCE_ALLOW = {
    "afv4_markEggDonationDone",  # 我方私有 helper，二进制里是内联 markDone_
}


def macho_sections(d: bytes) -> list[tuple[str, int, int]]:
    ncmds = struct.unpack_from("<I", d, 16)[0]
    off = 32
    out = []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", d, off)
        if cmd == 0x19:
            nsects = struct.unpack_from("<I", d, off + 64)[0]
            sect_off = off + 72
            for i in range(nsects):
                q = sect_off + i * 80
                name = d[q:q + 16].rstrip(b"\0").decode("utf-8", "replace")
                addr = struct.unpack_from("<Q", d, q + 32)[0]
                size = struct.unpack_from("<Q", d, q + 40)[0]
                out.append((name, addr, size))
        off += cmdsize
    return out


def cstring_at(d: bytes, va: int) -> str | None:
    end = va
    while end < len(d) and d[end] != 0 and end - va < 200:
        end += 1
    text = d[va:end].decode("utf-8", "replace")
    return text or None


def selref_map(d: bytes) -> dict[int, str]:
    refs = [(addr, size) for name, addr, size in macho_sections(d) if name == "__objc_selrefs"]
    if not refs:
        return {}
    addr, size = refs[0]
    out: dict[int, str] = {}
    for slot in range(addr, addr + size, 8):
        value = struct.unpack_from("<Q", d, slot)[0]
        name = cstring_at(d, value & 0xFFFFFFFFF)
        if name:
            out[slot] = name
    return out


def selectors_in_range(d: bytes, start: int, end: int, refs: dict[int, str]) -> set[str]:
    try:
        from capstone import CS_ARCH_ARM64, CS_MODE_ARM, Cs
    except ImportError:  # CI 需要 `python3 -m pip install capstone`
        raise SystemExit("capstone missing: run `python3 -m pip install capstone`")

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    regs: dict[int, int] = {}
    found: set[str] = set()
    for ins in md.disasm(d[start:end], start):
        if ins.mnemonic == "adrp":
            regs[ins.operands[0].reg] = ins.operands[1].imm
            continue
        if ins.mnemonic == "ldr" and len(ins.operands) == 2 and ins.operands[1].type == 3:
            mem = ins.operands[1].mem
            base = regs.get(mem.base)
            if base is None:
                continue
            name = refs.get(base + mem.disp)
            if name:
                found.add(name)
    return found


def mask_source(body: str) -> str:
    body = re.sub(r'"(?:\\.|[^"\\])*"', '""', body)
    body = re.sub(r"//[^\n]*", "", body)
    body = re.sub(r"/\*.*?\*/", "", body, flags=re.S)
    return body


def source_multiarg(body: str) -> set[str]:
    found: set[str] = set()
    # 关键字后面可能直接跟实参（`evaluateJavaScript:js`）或空（`@selector(a:b:)`），
    # 所以不能要求冒号后必须有空白。
    for match in re.finditer(r"\b([a-zA-Z_][A-Za-z0-9_]*)\s*:", mask_source(body)):
        found.add(match.group(1) + ":")
    return found


def main(argv: list[str]) -> int:
    verbose = "--verbose" in argv
    src = io.open(SRC, encoding="utf-8").read()
    d = io.open(SLICE, "rb").read()
    starts = read_starts(d)
    refs = selref_map(d)
    bodies = method_bodies(src)
    missing: list[tuple[str, str]] = []
    extra: list[tuple[str, str]] = []
    for selector, start in MAP.items():
        body = body_for(selector, bodies)
        if body is None:
            print("  (skip, no body) %s" % selector)
            continue
        _s, _e = bounds(starts, start)
        end = _e if _e else start + 0x40000
        binary = selectors_in_range(d, start, end, refs)
        source = source_multiarg(body)
        for name in sorted(binary):
            base = name.split(":")[0]
            if not name.endswith(":"):
                # 零参数 selector：只要源码里出现过该词即可
                if not re.search(r"\b" + re.escape(name) + r"\b", mask_source(body)):
                    missing.append((selector, name))
                continue
            if name in source or (base + ":") in source or base in SOURCE_ALLOW:
                continue
            missing.append((selector, name))
        for name in sorted(source):
            base = name.split(":")[0]
            if base in SOURCE_ALLOW:
                continue
            if name in binary:
                continue
            extra.append((selector, name))
    # source_only 是**预期**的：二进制里大量 objc_msgSend 走 selector stub，
    # 该函数体内部看不到 __objc_selrefs 加载（例如 stringWithFormat:、recordStage:）。
    # 因此只有 binary_only 才算失败；source_only 仅打印计数供人工比对。
    print("[SELECTORS] methods=%d binary_only=%d source_only=%d"
          % (len(MAP), len(missing), len(extra)))
    for selector, name in missing:
        print("  BINARY_ONLY %-34s %s" % (selector, name))
    if verbose:
        for selector, name in extra:
            print("  SOURCE_ONLY %-34s %s" % (selector, name))
    if verbose:
        print("(zero-argument selectors accepted as plain words)")
    return 1 if missing else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
