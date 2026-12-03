#!/usr/bin/env python3
"""Cross-check comparison/key string literals used inside AFV4Modules.m methods
against the literals actually referenced by the matching v4.0.12 function.

Motivation: the `immediateClaim:true` bug -- a literal that never appears in the
binary and therefore can never match real JSON.

Usage: python tools/check_method_literals.py [--verbose]
"""
from __future__ import annotations

import io
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from objc_methods import body_for, method_bodies
from v4012_fnbounds import bounds, read_starts
from v4012_fnstrings import decode

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "rebuild", "RecoveredV4012", "classes", "AFV4Modules.m")
SLICE = os.path.join(ROOT, "capture", "slice-v4012-arm64.dylib")

MAP = {
    # 值仅为函数起点；终点由 LC_FUNCTION_STARTS 精确推导（见 tools/v4012_fnbounds.py）。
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
    # 发送/辅助方法（请求体键名最容易写错，如 periodId/stageId/medal 这类）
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
    # 分派/状态/后台调度（AFV4Modules 自有或 Manager 侧等价实现）
    "dispatchResponse:": 0xECAC8,
    "loadSwitchesFromDefaults": 0xE4F78,
    "beginRound": 0xE5478,
    "today": 0xE5994,
    "markDone:": 0xED0D0,
    "afpAutoOpenTaskPages": 0x5E6B4,
    "runAllScenesBackground": 0x5D3C0,
}

EXTRACT_RE = re.compile(
    r'afv4_findValue:@"((?:[^"\\]|\\.)*)"'
    r'|containsString:@"((?:[^"\\]|\\.)*)"'
    r'|isEqualToString:@"((?:[^"\\]|\\.)*)"'
    r'|hasPrefix:@"((?:[^"\\]|\\.)*)"'
    r'|\[@"((?:[^"\\]|\\.)*)"\]'
)

# stringWithFormat: 后面的 @"..." 片段（可能是多行拼接）。只取含中文的，用作
# 「stage 文案必须真的存在于二进制」这一道校验；纯英文/纯格式串容易与别的函数撞车。
CJK = re.compile(r"[\u3000-\u9fff\uff00-\uffef]")

# 插件自有诊断日志的专用前缀：这些文案是有意新写的，不声称来自二进制。
OWN_PREFIX = "v4 插件 · "

# dispatchResponse: 里的内部 scene 标识（只在本文件内做 if/else 分派，不是二进制字符串）。
SCENE_ALLOW = {
    "parcelList", "parcelQuery", "REPORT", "kitchen", "soldby", "snack",
    "minerIndex", "minerFinish", "youthCheckIn", "youthIndex", "youthDraw",
    "parcelReceive", "parcelBalance", "supportAgriDraw", "charity",
}


def format_literals(body: str) -> list[str]:
    """Return the concatenated literal arguments of every stringWithFormat: call."""
    out: list[str] = []
    pos = 0
    while True:
        idx = body.find("stringWithFormat:", pos)
        if idx < 0:
            return out
        pos = idx + len("stringWithFormat:")
        chunks: list[str] = []
        while True:
            while pos < len(body) and body[pos] in " \t\r\n":
                pos += 1
            if not body.startswith('@"', pos):
                break
            m = re.match(r'@"((?:[^"\\]|\\.)*)"', body[pos:])
            if not m:
                break
            chunks.append(m.group(1))
            pos += m.end()
        if chunks:
            lit = unescape("".join(chunks))
            if len(lit) >= 4 and CJK.search(lit):
                out.append(lit)


def unescape(text: str) -> str:
    return text.replace('\\"', '"').replace("\\n", "\n").replace("\\\\", "\\")


def range_texts(d: bytes, start: int, end: int) -> list[str]:
    try:
        from capstone import CS_ARCH_ARM64, CS_MODE_ARM, Cs
        from capstone.arm64 import ARM64_OP_IMM
    except ImportError:  # CI 需要 `python3 -m pip install capstone`
        raise SystemExit("capstone missing: run `python3 -m pip install capstone`")

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    regs: dict[int, int] = {}
    out: list[str] = []
    for ins in md.disasm(d[start:end], start):
        if ins.mnemonic == "adrp":
            regs[ins.operands[0].reg] = ins.operands[1].imm
        elif ins.mnemonic == "add" and len(ins.operands) == 3:
            a, b, c = ins.operands
            if a.reg == b.reg and c.type == ARM64_OP_IMM:
                base = regs.get(a.reg)
                if base is None:
                    continue
                text = decode(d, base + c.imm)
                if text:
                    out.append(text)
    return out


def main(argv: list[str]) -> int:
    verbose = "--verbose" in argv
    src = io.open(SRC, encoding="utf-8").read()
    d = io.open(SLICE, "rb").read()
    bodies = method_bodies(src)
    starts = read_starts(d)
    problems: list[tuple[str, str]] = []
    checked = 0
    for selector, start in MAP.items():
        body = body_for(selector, bodies)
        if body is None:
            print("  (skip, no body) %s" % selector)
            continue
        _s, _e = bounds(starts, start)
        end = _e if _e else start + 0x40000
        haystack = "\n".join(range_texts(d, start, end))
        literals: list[str] = []
        for match in EXTRACT_RE.finditer(body):
            literals.append(unescape(next(g for g in match.groups() if g is not None)))
        literals.extend(format_literals(body))
        for lit in literals:
            if len(lit) < 2 or lit.startswith(OWN_PREFIX) or lit in SCENE_ALLOW:
                continue
            checked += 1
            if (lit in haystack
                    or lit.encode("utf-8") in d          # __cstring 里的 ASCII 字面量
                    or lit.encode("utf-16-le") in d):    # __ustring 里的中文
                continue
            problems.append((selector, lit))
    print("[LITERALS] methods=%d compared=%d suspicious=%d"
          % (len(MAP), checked, len(problems)))
    for selector, lit in problems:
        print("  SUSPECT %-34s %r" % (selector, lit))
    if verbose:
        print("(all comparisons checked)")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
