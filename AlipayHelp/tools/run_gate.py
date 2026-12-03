#!/usr/bin/env python3
"""Minimal runner for the rebuild shell gates on a machine without bash.

Supports the subset the gates use: comments, line continuations, `for VAR in
WORDS; do ... done`, `VAR=value` assignments, a `need 'pattern'` helper
(equivalent to grep -q in $FILE), and `grep -q <pat> <file> || fail <msg>`.

Usage: python tools/run_gate.py rebuild/tests/check_v4012_settings.sh [...]
"""
from __future__ import annotations

import glob
import io
import re
import shlex
import sys
from pathlib import Path


def logical_lines(script: Path):
    buf = ""
    for raw in io.open(script, encoding="utf-8", errors="replace"):
        line = raw.rstrip("\n")
        if line.rstrip().endswith("\\"):
            buf += line.rstrip()[:-1] + " "
            continue
        buf += line
        yield buf.strip()
        buf = ""
    if buf.strip():
        yield buf.strip()


def expand(text: str, env: dict[str, str]) -> str:
    text = text.replace('$(dirname "$0")/../', '').replace('$(dirname $0)/../', '')
    for k, v in env.items():
        text = text.replace("${" + k + "}", v).replace("$" + k, v)
    return text


def pattern_hit(pattern: str, text: str, fixed: bool = False) -> bool:
    if fixed:
        return pattern in text
    try:
        return re.search(pattern, text) is not None
    except re.error:
        return pattern in text


def run(script: Path, cwd: Path) -> tuple[int, int, list[str]]:
    checks = failed = 0
    failures: list[str] = []
    env: dict[str, str] = {}
    loops: list[tuple[str, list[str]]] = []

    def check_glob(pattern: str) -> None:
        nonlocal checks, failed
        checks += 1
        hits = [p for p in glob.glob(str(cwd / pattern)) if Path(p).is_file()]
        if not hits:
            if pattern.startswith("build/") and not (cwd / "build").exists():
                # Local runs have no Xcode toolchain; CI runs `make` first and the
                # real bash gate asserts the artifacts. Do not fake a failure here.
                print(f"  skip {pattern} (build/ not built locally)")
                return
            failed += 1
            failures.append(f"missing file matching {pattern}")

    def check(pattern: str, target_name: str, fixed: bool = False, negative: bool = False) -> None:
        nonlocal checks, failed
        checks += 1
        target = cwd / target_name
        if not target.exists():
            failed += 1
            failures.append(f"missing file {target_name}")
            return
        text = io.open(target, encoding="utf-8", errors="replace").read()
        hit = pattern_hit(pattern, text, fixed)
        if negative:
            if hit:
                failed += 1
                failures.append(f"forbidden pattern present in {target_name}: {pattern}")
            return
        if not hit:
            failed += 1
            failures.append(f"pattern not in {target_name}: {pattern}")

    for line in logical_lines(script):
        if not line or line.startswith("#"):
            continue
        if line.startswith("for ") and "; do" in line:
            m = re.match(r"for\s+(\w+)\s+in\s+(.*)", line.split("; do")[0])
            if m:
                loops.append((m.group(1), m.group(2).split()))
            continue
        if line == "done":
            if loops:
                loops.pop()
            continue
        # the gates' loop body is always one grep/need per word
        if loops:
            var, words = loops[-1]
            for word in words:
                env[var] = word
                handle(line, env, check, check_glob)
            continue
        handle(line, env, check, check_glob)
    return checks, failed, failures


def handle(line: str, env: dict[str, str], check, check_glob) -> None:
    m = re.match(r'test -n "\$\(ls (.+?) 2>/dev/null\)"', line)
    if m:
        # File-existence assertion: `test -n "$(ls "$(dirname "$0")/../build"/*.dylib 2>/dev/null)"`.
        pattern = m.group(1)
        pattern = pattern.replace('"$(dirname "$0")/../', "").replace('"', "").strip()
        check_glob(pattern)
        return
    m = re.match(r"need\(\)\s*\{.*grep -[A-Za-z]*q[A-Za-z]*\s+\"\$1\"\s+\"\$(\w+)\"", line)
    if m:
        env["_NEED_FILE"] = m.group(1)
        return
    m = re.match(r"^(\w+)=(.+)$", line)
    if m:
        value = m.group(2).strip()
        if len(value) >= 2 and value[0] == value[-1] and value[0] in "'\"":
            value = value[1:-1]
        env[m.group(1)] = expand(value, env)
        return
    if line.startswith("need "):
        try:
            parts = shlex.split(line)
        except ValueError:
            return
        if len(parts) >= 2:
            pat = expand(parts[1], env)
            file_var = env.get("_NEED_FILE", "FILE")
            check(pat, env.get(file_var, "PortEntryV3328Merged.m"), fixed=True)
        return
    if line.startswith("if grep "):
        # `if grep -q PAT FILE...; then fail "..."; fi` is a *negative* assertion:
        # the gate must FAIL when the pattern is present.
        body = line.split("; then")[0].split(" then")[0][len("if grep "):].strip()
        try:
            parts = shlex.split(body)
        except ValueError:
            return
        flags = [p for p in parts if p.startswith("-")]
        rest = [p for p in parts if not p.startswith("-")]
        if len(rest) < 2:
            return
        fixed = any(("F" in f) for f in flags)
        pat, files = rest[0], rest[1:]
        for f in files:
            check(expand(pat, env), expand(f, env), fixed=fixed, negative=True)
        return
    if line.startswith("grep ") and ("-q" in line.split() or "-Fq" in line.split() or "-qF" in line.split()):
        if '"$1"' in line:
            return 0  # helper function body, not a real assertion
        body = line.split("||")[0]
        try:
            parts = shlex.split(body)
        except ValueError:
            return
        fixed = any(flag in body for flag in ("-F", "-qF", "-Fq"))
        tail = line[len(body):] if body.strip() else ""
        if not tail:
            # find the file argument's end inside the whole line
            idx = line.find(expand(parts[3], env))
            tail = line[idx + len(expand(parts[3], env)):] if idx >= 0 else ""
        negative = ("then exit 1" in tail) or ("&&" in tail and "exit 1" in tail)
        if len(parts) >= 4 and not line.startswith("sed "):
            check(expand(parts[2], env), expand(parts[3], env), fixed=fixed, negative=negative)


def main(argv: list[str]) -> int:
    if len(argv) < 2:
        print("usage: run_gate.py <script.sh> [...]")
        return 2
    root = Path(__file__).resolve().parents[1]
    rebuild = root / "rebuild"
    total = bad = 0
    for name in argv[1:]:
        script = Path(name) if Path(name).is_absolute() else (root / name)
        checks, failed, messages = run(script, rebuild)
        total += checks
        bad += failed
        print(f"{script.name}: {checks} checks, {failed} failed")
        for msg in messages:
            print(f"  FAIL {msg}")
    print(f"TOTAL: {total} checks, {bad} failed")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
