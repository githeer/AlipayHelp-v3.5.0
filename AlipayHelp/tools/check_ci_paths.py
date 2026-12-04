"""CI self-consistency.

Three things must stay in sync:
  1. every python gate the workflow runs exists on disk;
  2. the workflow and `rebuild/Makefile test` run the *same* gate wrapper
     (`tools/run_ci_gates.py`) -- otherwise "green locally, red in CI" is possible;
  3. every gate listed inside the wrapper points at a real file, and any
     third-party import it needs (capstone) is installed by the workflow.
"""
import io
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WORKFLOW = os.path.join(ROOT, os.pardir, ".github", "workflows", "build.yml")
MAKEFILE = os.path.join(ROOT, "rebuild", "Makefile")
WRAPPER = os.path.join(ROOT, "tools", "run_ci_gates.py")

if not os.path.exists(WORKFLOW):
    print(f"[CI] workflow not found: {os.path.abspath(WORKFLOW)}")
    sys.exit(1)
if not os.path.exists(WRAPPER):
    print(f"[CI] FAILED gate wrapper missing: {os.path.abspath(WRAPPER)}")
    sys.exit(1)

wf = io.open(WORKFLOW, encoding="utf-8").read()
mk = io.open(MAKEFILE, encoding="utf-8").read()
wrap = io.open(WRAPPER, encoding="utf-8").read()

ci_tools = sorted(set(re.findall(r"python3\s+(tools/[A-Za-z0-9_.\-]+\.py)", wf)))
missing = [p for p in ci_tools if not os.path.exists(os.path.join(ROOT, p))]
if missing:
    print(f"[CI] FAILED missing files referenced by workflow: {missing}")
    sys.exit(1)

if "python3 tools/run_ci_gates.py" not in wf:
    print("[CI] FAILED workflow does not run tools/run_ci_gates.py")
    sys.exit(1)
if "python3 ../tools/run_ci_gates.py" not in mk:
    print("[CI] FAILED rebuild/Makefile test does not run tools/run_ci_gates.py")
    sys.exit(1)

# Every gate listed in the wrapper must reference an existing file.
gate_tools = sorted(set(re.findall(r'"tools/([A-Za-z0-9_.\-]+\.py)"', wrap)))
missing_gate = [p for p in gate_tools if not os.path.exists(os.path.join(ROOT, "tools", p))]
if missing_gate:
    print(f"[CI] FAILED wrapper references missing gates: {missing_gate}")
    sys.exit(1)
targets = sorted(set(re.findall(r'"(rebuild/[A-Za-z0-9_./\-]+)"', wrap)))
missing_target = [p for p in targets if not os.path.exists(os.path.join(ROOT, p))]
if missing_target:
    print(f"[CI] FAILED wrapper references missing targets: {missing_target}")
    sys.exit(1)

print(f"[CI] workflow gates={len(ci_tools)} wrapper gates={len(gate_tools)} targets={len(targets)}")

# Makefile itself must be able to run every shell gate it references.
mk_sh = sorted(set(re.findall(r"sh\s+(tests/[A-Za-z0-9_.\-]+\.sh)", mk)))
missing_sh = [p for p in mk_sh if not os.path.exists(os.path.join(ROOT, "rebuild", p))]
if missing_sh:
    print(f"[CI] FAILED missing shell gates in Makefile: {missing_sh}")
    sys.exit(1)

# Third-party imports used by gates must be installed by the workflow itself.
# (A missing `capstone` turns every disassembly gate into a hard CI failure.)
third_party = set()
for rel in gate_tools:
    text = io.open(os.path.join(ROOT, "tools", rel), encoding="utf-8").read()
    for mod in ("capstone",):
        if f"import {mod}" in text or f"from {mod} " in text:
            third_party.add(mod)
for mod in sorted(third_party):
    if "pip install" not in wf or mod not in wf:
        print(f"[CI] FAILED workflow uses {mod} in a gate but never installs it")
        sys.exit(1)
if third_party:
    print(f"[CI] third-party deps installed: {sorted(third_party)}")


# Artifact / release names must follow the Makefile VERSION, otherwise a version
# bump silently keeps publishing an old-named zip (the 3.5.9 build produced a
# `alipayHelp-3.5.8` artifact because the workflow was not bumped).
vm = re.search(r"VERSION\s*:=\s*(\S+)", mk)
if not vm:
    print("[CI] FAILED Makefile has no VERSION")
    sys.exit(1)
version = vm.group(1)
_TEMPLATE = "${{ steps.ver.outputs.value }}"
if _TEMPLATE in wf:
    # 版本号由 workflow 现读 Makefile（单一来源）：确认读取步骤真的解析 VERSION，
    # 且产物/标签都引用这个 step 输出，避免模板写错后静默发布旧名字。
    reads_makefile = bool(re.search(
        r"sed -n 's/\^VERSION.*Makefile", wf)) and 'echo "value=$v" >> "$GITHUB_OUTPUT"' in wf
    if not reads_makefile:
        print("[CI] FAILED workflow templates the version but does not read VERSION from Makefile")
        sys.exit(1)
    if ("name: alipayHelp-" + _TEMPLATE) not in wf:
        print("[CI] FAILED templated upload artifact name must use steps.ver.outputs.value")
        sys.exit(1)
    if ("v" + _TEMPLATE + "-test-") not in wf:
        print("[CI] FAILED templated release tag must use steps.ver.outputs.value")
        sys.exit(1)
    print(f"[CI] artifact/tag names derive from Makefile VERSION (templated, now {version})")
else:
    if ("name: alipayHelp-" + version) not in wf:
        print(f"[CI] FAILED workflow upload artifact name must follow VERSION {version}")
        sys.exit(1)
    if ("v" + version + "-test") not in wf:
        print(f"[CI] FAILED workflow release tag must follow VERSION {version}")
        sys.exit(1)
    print(f"[CI] artifact/tag names follow VERSION {version}")

print("[CI] ok")
