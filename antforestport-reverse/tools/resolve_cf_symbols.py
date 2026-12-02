"""Resolve Ghidra's `cf_*` / `cfstringStruct_0x...` labels to real strings.

Uses capture/cf-symbols.tsv (name -> address, from Ghidra) and
capture/constants-arm64.json (address -> decoded text, from the Mach-O
__cfstring table).  Output: capture/cf-resolved.json.
"""
import json
import re
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
TSV = CASE / "capture" / "cf-symbols.tsv"
CONST = CASE / "capture" / "constants-arm64.json"
OUT = CASE / "capture" / "cf-resolved.json"


def main():
    const = json.loads(CONST.read_text(encoding="utf-8"))
    cf = {k.lower(): v for k, v in const["cfstrings"].items()}
    # also accept addresses without the 0x prefix / zero padded
    def norm(a):
        a = a.strip().lower()
        if a.startswith("0x"):
            a = a[2:]
        try:
            return hex(int(a, 16))
        except ValueError:
            return None

    by_addr = {norm(k): v for k, v in const["cfstrings"].items()}
    resolved, unresolved = {}, {}
    stats = {"cf_": 0, "cfstringStruct": 0, "PTR_s_": 0}
    for line in TSV.read_text(encoding="utf-8", errors="ignore").splitlines():
        if "\t" not in line:
            continue
        name, addr = line.split("\t", 1)
        n = norm(addr)
        if name.startswith("cf_") or name.startswith("cfstringStruct"):
            if n and n in by_addr:
                resolved[name] = by_addr[n]
                stats["cf_" if name.startswith("cf_") else "cfstringStruct"] += 1
            else:
                unresolved[name] = addr
        elif name.startswith("PTR_s_"):
            stats["PTR_s_"] += 1
    OUT.write_text(json.dumps({"resolved": resolved, "unresolved": unresolved},
                              ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"resolved={len(resolved)} unresolved={len(unresolved)} {stats} -> {OUT}")
    print("--- samples ---")
    for k in ("cf_ibU_", "cf_s", "cf_Ng", "cf__c", "cf__gv", "cf_______", "cf__",
              "cf_goldenbean", "cf_title", "cf_urlKeys", "cfstringStruct_00126d98",
              "cfstringStruct_00126db8", "cf_newline_s_", "cf_ACTION_", "cf__ceQ",
              "cf_nzze_", "cf_SnLU__", "cf_Sm", "cf_nzz", "cf_>f_y_", "cf_qW"):
        if k in resolved:
            print(f"  {k:30s} = {resolved[k]!r}")
        elif k in unresolved:
            print(f"  {k:30s} = <unresolved {unresolved[k]}>")
        else:
            print(f"  {k:30s} = <no symbol>")


if __name__ == "__main__":
    main()
