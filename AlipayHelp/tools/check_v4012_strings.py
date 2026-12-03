#!/usr/bin/env python3
"""Verify that RPC operations / tags / URLs / opaque tokens hard-coded in AFV4Modules.m
exist verbatim in the arm64 slice of AntForestPort-v4.0.12-ci.dylib (ASCII check).

Usage: python tools/check_v4012_strings.py
"""
from __future__ import annotations

import io
import re
import sys

SRC = "rebuild/RecoveredV4012/classes/AFV4Modules.m"
SLICE = "capture/slice-v4012-arm64.dylib"

OP_RE = re.compile(r'@"((?:com\.alipay|alipay\.)[A-Za-z0-9_.]+)"')
URL_RE = re.compile(r'@"(https://[^"\\]+)"')
TAG_RE = re.compile(r'tag:@"(v4[A-Za-z0-9_]+)"')
# 不透明 token（例如顺风车 taskCenInfo）：纯字母数字且 ≥20 字符的字面量。
TOKEN_RE = re.compile(r'@"([A-Za-z0-9]{20,})"')


def main() -> int:
    text = io.open(SRC, encoding="utf-8").read()
    blob = io.open(SLICE, "rb").read()

    ops = sorted(set(OP_RE.findall(text)))
    urls = sorted(set(URL_RE.findall(text)))
    tags = sorted(set(TAG_RE.findall(text)))
    tokens = sorted(set(TOKEN_RE.findall(text)))

    missing = []
    for item in ops + urls + tags + tokens:
        if item.encode("utf-8") not in blob:
            missing.append(item)

    print("[V4012-STRINGS] ops=%d urls=%d tags=%d tokens=%d missing=%d"
          % (len(ops), len(urls), len(tags), len(tokens), len(missing)))
    for item in missing:
        print("  MISSING", item)
    if missing:
        print("FAIL: literals above are not present in the v4.0.12 binary")
        return 1
    print("ok: every RPC op / URL / token literal is present verbatim in the slice")
    return 0


if __name__ == "__main__":
    sys.exit(main())
