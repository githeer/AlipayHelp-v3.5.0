"""CI self-consistency: every python gate referenced by the workflow exists,
and every CI gate is also wired into `rebuild/Makefile`'s test target."""
import io
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WORKFLOW = os.path.join(ROOT, os.pardir, ".github", "workflows", "build.yml")
MAKEFILE = os.path.join(ROOT, "rebuild", "Makefile")

if not os.path.exists(WORKFLOW):
    print(f"[CI] workflow not found: {os.path.abspath(WORKFLOW)}")
    sys.exit(1)

wf = io.open(WORKFLOW, encoding="utf-8").read()
mk = io.open(MAKEFILE, encoding="utf-8").read()

ci_tools = sorted(set(re.findall(r"python3\s+(tools/[A-Za-z0-9_.\-]+\.py)", wf)))
missing = [p for p in ci_tools if not os.path.exists(os.path.join(ROOT, p))]
if missing:
    print(f"[CI] FAILED missing files referenced by workflow: {missing}")
    sys.exit(1)

mk_tools = sorted(set(re.findall(r"python3\s+\.\./(tools/[A-Za-z0-9_.\-]+\.py)", mk)))
not_wired = [p for p in ci_tools if f"python3 ../{p}" not in mk]
print(f"[CI] workflow gates={len(ci_tools)} make-test gates={len(mk_tools)} unwired={len(not_wired)}")
for p in not_wired:
    print(f"[CI] WARN not in make test: {p}")

# Makefile itself must be able to run every shell gate it references.
mk_sh = sorted(set(re.findall(r"sh\s+(tests/[A-Za-z0-9_.\-]+\.sh)", mk)))
missing_sh = [p for p in mk_sh if not os.path.exists(os.path.join(ROOT, "rebuild", p))]
if missing_sh:
    print(f"[CI] FAILED missing shell gates in Makefile: {missing_sh}")
    sys.exit(1)

# Third-party imports used by CI gates must be installed by the workflow itself.
# (A missing `capstone` turns every disassembly gate into a hard CI failure.)
third_party = set()
for rel in ci_tools:
    text = io.open(os.path.join(ROOT, rel), encoding="utf-8").read()
    for mod in ("capstone",):
        if f"import {mod}" in text or f"from {mod} " in text:
            third_party.add(mod)
for mod in sorted(third_party):
    if f"pip install" not in wf or mod not in wf:
        print(f"[CI] FAILED workflow uses {mod} in a gate but never installs it")
        sys.exit(1)
if third_party:
    print(f"[CI] third-party deps installed: {sorted(third_party)}")

print("[CI] ok")
