#!/usr/bin/env python3
"""3.5.8 layout gate: switch placement, stats font, keepalive double-binding."""
import io
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FILES = [ROOT / "rebuild" / "PortEntryV3328Merged.m", ROOT / "rebuild" / "PortEntry.m"]
problems = []
for f in FILES:
    s = io.open(f, encoding="utf-8").read()
    i_self = s.find('@"收取自己能量"')
    i_rain = s.find('@"自动能量雨"')
    i_rev = s.find('@"自动复活好友过期能量"')
    if not (0 <= i_self < i_rev and 0 <= i_rain < i_rev):
        problems.append("%s: self/rain switches are not placed before revive" % f.name)
    if "rainRow" in s or "selfRow" in s:
        problems.append("%s: log panel still contains a removed row" % f.name)
    if "monospacedDigitSystemFontOfSize:13" not in s:
        problems.append("%s: stats font is not 13pt" % f.name)
    impl = s.find("@implementation AntForestSettingsPanel")
    if impl < 0:
        problems.append("%s: AntForestSettingsPanel implementation missing" % f.name)
    else:
        nxt = s.find("@implementation", impl + 10)
        region = s[impl:nxt if nxt > 0 else len(s)]
        if "selfCollectRow" not in region or "autoRainRow" not in region:
            problems.append("%s: self-collect / auto-rain rows missing from settings panel" % f.name)
        if "- (void)toggleSelfCollect:(UISwitch *)sender" not in region:
            problems.append("%s: settings panel has no self-collect handler" % f.name)
    for sel in ("- (void)toggleAutoCollect:(UISwitch *)sender {",
                "- (void)toggleBackgroundLoop:(UISwitch *)sender {"):
        start = s.find(sel)
        if start < 0:
            problems.append("%s: %s missing" % (f.name, re.search(r"\)(\w+):", sel).group(1)))
            continue
        end = s.find("\n}\n", start)
        body = s[start:end if end > 0 else len(s)]
        if "[[AFBackgroundKeepAlive sharedInstance] refresh];" not in body:
            problems.append("%s: keepalive not refreshed by %s" % (f.name, re.search(r"\)(\w+):", sel).group(1)))

if problems:
    for p in problems:
        print("FAIL", p)
    sys.exit(1)
print("[LAYOUT] ok (2 files: switch order, stats font, keepalive binding)")
