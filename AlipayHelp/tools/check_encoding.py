"""Source encoding hygiene for the ObjC/C sources and the build/test scripts.

Why: a stray U+FEFF (BOM) inserted mid-file is invisible in every editor that
renders it as zero-width, but clang reports it as

    error: unknown type name '\ufeff'
    error: expected identifier or '('

and the whole dylib build dies.  The same class of failure comes from a UTF-8
BOM written by PowerShell's `Set-Content -Encoding UTF8` (which emits BOM) and
from a file that mixes CRLF and LF.  None of those are visible in `git diff`.

This gate fails on:
  1. bytes that are not valid UTF-8;
  2. a UTF-8 BOM at the start of the file;
  3. any U+FEFF anywhere else (ZWNBSP / mid-file BOM);
  4. NUL bytes (a binary blob pasted into a source file);
  5. CRLF and lone LF mixed inside one file (whole-file CRLF or whole-file LF
     is fine -- the repo has both styles, git normalises on commit).
"""
import io
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

GLOBS = [
    "rebuild/antforest/**/*.m",
    "rebuild/antforest/**/*.h",
    "rebuild/PortEntry*.m",
    "rebuild/RecoveredV3328/**/*.m",
    "rebuild/RecoveredV4012/**/*.m",
    "rebuild/Makefile",
    "rebuild/tests/*.sh",
    "tools/*.py",
]

# 生成/取证目录里的大文件不是源码，扫它们只会浪费时间。
SKIP_DIRS = ("references", "capture", "artifacts", ".git")


def iter_targets():
    for pattern in GLOBS:
        base = pattern.split("**")[0].split("*")[0]
        base = base.rstrip("/")
        if not os.path.exists(os.path.join(ROOT, base)):
            continue
        if "**" in pattern:
            root_dir = os.path.join(ROOT, base)
            suffix = pattern.rsplit("*.", 1)[-1]
            for dirpath, dirnames, filenames in os.walk(root_dir):
                dirnames[:] = [d for d in dirnames if d not in SKIP_DIRS]
                for name in filenames:
                    if name.endswith("." + suffix):
                        yield os.path.join(dirpath, name)
        else:
            for rel in __import__("glob").glob(os.path.join(ROOT, pattern)):
                yield rel


def rel(path):
    return os.path.relpath(path, ROOT).replace(os.sep, "/")


def check(path):
    problems = []
    raw = io.open(path, "rb").read()

    if raw.startswith(b"\xef\xbb\xbf"):
        problems.append("UTF-8 BOM at start of file")

    try:
        text = raw.decode("utf-8")
    except UnicodeDecodeError as exc:
        problems.append("not valid UTF-8: %s" % exc)
        return problems

    if "\x00" in text:
        problems.append("NUL byte")

    zwnbsp = text.count("\ufeff")
    if zwnbsp:
        # 首个字符若是 BOM 已在上面单独判定，这里只报"文件内部"的数量。
        first = text.startswith("\ufeff")
        bad = zwnbsp - 1 if first else zwnbsp
        if bad:
            for line_no, line in enumerate(text.splitlines(), 1):
                if "\ufeff" in line:
                    problems.append("U+FEFF at line %d: %s" % (line_no, line.strip()[:60]))
                    break

    crlf = text.count("\r\n")
    lone_lf = text.count("\n") - crlf
    lone_cr = text.count("\r") - crlf
    if crlf and (lone_lf or lone_cr):
        problems.append("mixed line endings (CRLF=%d, LF=%d, CR=%d)" % (crlf, lone_lf, lone_cr))

    return problems


def main():
    files = sorted(set(iter_targets()))
    failed = 0
    for path in files:
        problems = check(path)
        if problems:
            failed += 1
            for problem in problems:
                print("[ENC] %s: %s" % (rel(path), problem))
                print("::error file=%s::%s" % (rel(path), problem))
    if failed:
        print("[ENC] FAILED %d/%d files" % (failed, len(files)))
        return 1
    print("[ENC] ok (%d files)" % len(files))
    return 0


if __name__ == "__main__":
    sys.exit(main())
