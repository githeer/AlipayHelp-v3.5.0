"""Run every structural gate in one place, in CI-friendly order.

Why this exists: the workflow used to list 19 `python3 tools/...` lines.  When one
of them failed, GitHub only showed "Process completed with exit code 1" and we had
to guess which.  This wrapper prints the failing gate on stdout *and* as a
`::error::` annotation, so a red build names its own cause.

Used by `.github/workflows/build.yml` (structural step) and by
`rebuild/Makefile`'s `test` target, so local and CI run exactly the same set.
"""
import io
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.abspath(__file__))
AP = os.path.join(ROOT, os.pardir)

# (label, argv)
GATES = [
    ("braces:PortEntryV3328Merged", ["python3", "tools/check_braces.py", "rebuild/PortEntryV3328Merged.m"]),
    ("braces:PortEntry", ["python3", "tools/check_braces.py", "rebuild/PortEntry.m"]),
    ("braces:AFV4Modules", ["python3", "tools/check_braces.py", "rebuild/RecoveredV4012/classes/AFV4Modules.m"]),
    ("braces:Manager", ["python3", "tools/check_braces.py", "rebuild/antforest/AntForestManagerV3328Merged.m"]),
    ("rain-overlay", ["python3", "tools/portentry_overlay.py", "--check", "--quiet"]),
    ("overlay-selftest", ["python3", "tools/selftest_overlay.py"]),
    ("encoding", ["python3", "tools/check_encoding.py"]),
    ("imports", ["python3", "tools/check_imports.py"]),
    ("objc-refs", ["python3", "tools/check_objc_refs.py"]),
    ("link-symbols", ["python3", "tools/check_link_symbols.py"]),
    ("c-prototypes", ["python3", "tools/check_c_prototypes.py"]),
    ("v4012-strings", ["python3", "tools/check_v4012_strings.py"]),
    ("v4012-props", ["python3", "tools/check_v4012_props.py"]),
    ("method-literals", ["python3", "tools/check_method_literals.py"]),
    ("method-selectors", ["python3", "tools/check_method_selectors.py"]),
    ("format-args", ["python3", "tools/check_format_args.py"]),
    ("at-literals", ["python3", "tools/check_at_literals.py"]),
    ("settings-layout", ["python3", "tools/check_settings_layout.py"]),
    ("mirror-v4", ["python3", "tools/check_mirror_v4.py"]),
    ("manager-guard", ["python3", "tools/manager_v4_guard.py"]),
    ("ci-paths", ["python3", "tools/check_ci_paths.py"]),
]


def main() -> int:
    os.chdir(AP)
    failures = []
    for label, argv in GATES:
        # Cloud runners have `python3`; the local harness runs through sys.executable.
        cmd = [sys.executable] + argv[1:]
        proc = subprocess.run(cmd, capture_output=True, text=True)
        out = (proc.stdout + proc.stderr).strip().splitlines()
        tail = out[-1] if out else "(no output)"
        if proc.returncode == 0:
            print(f"[gate] {label}: ok  {tail[:120]}")
        else:
            print(f"[gate] {label}: FAIL rc={proc.returncode}")
            for line in out[-12:]:
                print(f"    {line}")
            print(f"::error::structural gate failed: {label} (exit {proc.returncode})")
            failures.append(label)
    if failures:
        print(f"[gates] FAILED {len(failures)}/{len(GATES)}: {failures}")
        return 1
    print(f"[gates] ok ({len(GATES)} gates)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
