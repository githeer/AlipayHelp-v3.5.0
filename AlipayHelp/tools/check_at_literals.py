"""Catch Objective-C literal corruption that brace/literal gates cannot see.

Motivation (real CI failure, 2026-12-03): `afpCheckAndTriggerPageActionsForUrl:`
had ten `[u containsString:@pvphome]` lines -- the opening/closing `"` had been
dropped somewhere along the way.  clang says "unexpected '@' in program", but
every static gate we had passed: braces are balanced, selectors/literals look
fine, format strings fine.  This gate walks the source outside strings/comments
and rejects `@` followed by a bare identifier/number.

Allowed after `@`: `"`, `[`, `{`, `(`, `#`, `:`, another `@`, and the ObjC
keywords (`@interface`, `@property`, `@end`, `@selector(:)`, ...).
"""
import io
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SCAN_DIR = os.path.join(ROOT, "rebuild")

KEYWORDS = {
    "interface", "implementation", "end", "property", "synthesize", "dynamic",
    "selector", "protocol", "optional", "required", "class", "encode", "try",
    "catch", "finally", "throw", "autoreleasepool", "synchronized", "defs",
    "public", "private", "protected", "package", "import", "compatibility_alias",
    "available", "YES", "NO", "nil", "true", "false", "NULL",
}

ATTR_NAMES = re.compile(
    r"@(available|selector|property|protocol|interface|implementation|class|encode|import)\b")


def strip_line_comment_and_strings(line: str, in_block_comment: bool):
    """Return (code_only, in_block_comment) with strings/comments blanked."""
    out = []
    i = 0
    n = len(line)
    while i < n:
        if in_block_comment:
            end = line.find("*/", i)
            if end < 0:
                return "".join(out), True
            i = end + 2
            in_block_comment = False
            continue
        c = line[i]
        if c == "/" and i + 1 < n and line[i + 1] == "*":
            in_block_comment = True
            i += 2
            continue
        if c == "/" and i + 1 < n and line[i + 1] == "/":
            break
        if c == '"':
            out.append('"')
            i += 1
            while i < n:
                if line[i] == "\\":
                    i += 2
                    continue
                if line[i] == '"':
                    i += 1
                    break
                i += 1
            out.append('"')
            continue
        out.append(c)
        i += 1
    return "".join(out), in_block_comment


def check_text(text: str):
    """Return problems for a source text (used by the gate and its self-test)."""
    problems = []
    in_block = False
    for lineno, line in enumerate(text.splitlines(), 1):
        code, in_block = strip_line_comment_and_strings(line, in_block)
        for m in re.finditer("@", code):
            pos = m.start()
            nxt = code[pos + 1: pos + 2]
            if not nxt:
                continue
            if nxt in '"([{:#:@*' or nxt == "_":
                continue
            if nxt.isdigit() or nxt in "+-":
                # @1 / @3 / @(-1) are legal NSNumber literals.
                continue
            word = re.match(r"[A-Za-z0-9_]+", code[pos + 1:])
            if not word:
                continue
            name = word.group(0)
            if name in KEYWORDS:
                continue
            problems.append((lineno, snippet_of(code, pos)))
    return problems


def snippet_of(code: str, pos: int) -> str:
    left = max(0, pos - 40)
    right = min(len(code), pos + 40)
    return code[left:right].strip()


def check_file(path: str) -> list:
    text = io.open(path, encoding="utf-8", errors="replace").read()
    return check_text(text)


def selftest() -> int:
    bad = 'BOOL isPk = [u containsString:@pvphome];\n'
    good = ('x = @3; y = @""; z = @[ @"a" ]; @property (nonatomic) BOOL ok;\n'
            '// [u containsString:@pkfind] inside a comment is fine\n')
    b = check_text(bad)
    g = check_text(good)
    if len(b) != 1 or g:
        print(f"[AT] SELFTEST FAILED bad={len(b)} good={len(g)}")
        return 1
    print("[AT] selftest ok")
    return 0


def main() -> int:
    if selftest() != 0:
        return 1
    targets = []
    for dirpath, _dirs, files in os.walk(SCAN_DIR):
        for f in files:
            if f.endswith((".m", ".h")):
                targets.append(os.path.join(dirpath, f))
    bad = 0
    for path in sorted(targets):
        probs = check_file(path)
        for lineno, snippet in probs:
            rel = os.path.relpath(path, ROOT)
            print(f"[AT] FAILED {rel}:{lineno}: bare '@' before identifier -> {snippet[:100]}")
            bad += 1
    if bad:
        print(f"[AT] FAILED {bad} bare '@' token(s); a string literal lost its quotes")
        return 1
    print(f"[AT] ok ({len(targets)} objc sources scanned)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
