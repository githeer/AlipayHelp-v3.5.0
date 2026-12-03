"""Negative-control: if a merge undoes the energy-rain narrowing, the generator must abort.

Mutates the real PortEntryV3328Merged.m (restores it in `finally`), then runs
tools/apply_remaining.py for real and asserts it refuses to continue.
"""
from __future__ import annotations

import io
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TARGET = ROOT / "rebuild" / "PortEntryV3328Merged.m"
GOOD = '[respId hasPrefix:@"rpc_af_silent_"]'
BAD = '[respId containsString:@"af_silent_"]'


def main() -> int:
    original = io.open(TARGET, encoding="utf-8").read()
    if GOOD not in original:
        print("[NEG-GUARD] target anchor not found; skipping")
        return 2
    mutated = original.replace(GOOD, BAD, 1)
    try:
        io.open(TARGET, "w", encoding="utf-8", newline="\n").write(mutated)
        proc = subprocess.run(
            [sys.executable, str(ROOT / "tools" / "apply_remaining.py")],
            cwd=str(ROOT), capture_output=True, text=True, encoding="utf-8", errors="replace",
        )
    finally:
        io.open(TARGET, "w", encoding="utf-8", newline="\n").write(original)

    tail = "\n".join((proc.stdout or "").strip().splitlines()[-4:])
    print(f"rc={proc.returncode}")
    print(tail)
    if proc.returncode != 0 and ("RAIN-GUARD" in (proc.stdout + proc.stderr) or "能量雨" in (proc.stdout + proc.stderr)):
        print("[NEG-GUARD] ok: generator aborted when the rain fix was overwritten")
        return 0
    print("[NEG-GUARD] FAILED: generator did not abort")
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
