#!/usr/bin/env python3
"""Static reference check without a compiler.

1) For a class header/implementation pair: every method declared in the header
   must have a definition in the .m (and every definition should be declared).
2) For AFV4Modules.m: every selector sent to `manager` / `mgr` / `[AntForestManager sharedInstance]`
   must be declared in rebuild/antforest/AntForestManager.h.

Usage: python tools/check_objc_refs.py
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REBUILD = ROOT / "rebuild"

SEL_RE = r"([A-Za-z_][A-Za-z0-9_]*(?::[A-Za-z_][A-Za-z0-9_]*)*:)?"


def selector_of(body: str) -> str:
    """Build a selector from a method body like `foo:(id)a bar:(id)b;`."""
    body = body.strip().rstrip(";").strip()
    parts, buf = [], ""
    for ch in body:
        if ch == ":":
            parts.append(buf)
            buf = ""
        else:
            buf += ch
    if not parts:
        m = re.match(r"([A-Za-z_][A-Za-z0-9_]*)", body)
        return m.group(1) if m else ""
    parts.append(buf)
    kw = []
    for seg in parts[:-1]:
        ids = re.findall(r"[A-Za-z_][A-Za-z0-9_]*",
                         re.sub(r"\(\s*[A-Za-z_][A-Za-z0-9_ *]*\s*\)", " ", seg))
        if ids:
            kw.append(ids[-1])
    return ":".join(kw) + ":"


def signature_blocks(text: str) -> list[str]:
    """Join multi-line ObjC method signatures into one logical line."""
    lines = text.splitlines()
    blocks: list[str] = []
    i = 0
    while i < len(lines):
        s = lines[i].strip()
        if s.startswith("-") or s.startswith("+"):
            buf = s
            while ("{" not in buf) and (";" not in buf) and i + 1 < len(lines):
                i += 1
                buf += " " + lines[i].strip()
            blocks.append(buf)
        i += 1
    return blocks


def methods(text: str, sigil: str) -> set[str]:
    """Return selector names of - / + methods declared or defined in text."""
    out: set[str] = set()
    for block in signature_blocks(text):
        if not block.startswith(sigil):
            continue
        m = re.match(rf"{re.escape(sigil)}\s*\([^)]*\)\s*(.*)", block)
        if not m:
            continue
        body = m.group(1)
        body = re.split(r"\{|;", body, maxsplit=1)[0]
        sel = selector_of(body)
        if sel:
            out.add(sel)
    return out


def manager_selectors(text: str) -> set[str]:
    """Parse `[manager foo:a bar:b]` / `[mgr foo]` / `[m foo]` sends into full selectors.

    `m` is the local alias used throughout AFV4Modules (`AntForestManager *m`), so it
    must be covered too -- otherwise a misspelled Manager selector on `m` would only
    surface as a clang warning ("no visible @interface declares the selector").
    """
    out: set[str] = set()
    for m in re.finditer(r"\[\s*(?:manager|mgr|m)\s+", text):
        i = m.end()
        depth = 0
        body = []
        while i < len(text):
            ch = text[i]
            if ch == "[":
                depth += 1
            elif ch == "]":
                if depth == 0:
                    break
                depth -= 1
            body.append(ch)
            i += 1
        body_s = "".join(body).strip()
        if body_s.startswith("[") or not body_s:
            continue
        # split at top-level colons
        parts, buf, d = [], "", 0
        prev = ""
        for ch in body_s:
            if ch == "[":
                d += 1
            elif ch == "]":
                d -= 1
            if ch == ":" and d == 0 and prev != "?" and prev != " ":
                parts.append(buf)
                buf = ""
            else:
                buf += ch
            prev = ch
        parts.append(buf)
        if len(parts) < 2:
            kw = [re.match(r"\s*([A-Za-z_][A-Za-z0-9_]*)", parts[0]).group(1)] if parts[0].strip() else []
        else:
            kw = []
            for seg in parts[:-1]:
                ids = re.findall(r"[A-Za-z_][A-Za-z0-9_]*", re.sub(r"\(\s*[A-Za-z_][A-Za-z0-9_ ]*\s*\)", " ", seg))
                if ids:
                    kw.append(ids[-1])
        if not kw:
            continue
        sel = ":".join(kw) + (":" if len(parts) > 1 else "")
        out.add(sel)
    return out


def definitions(text: str, sigil: str) -> list[str]:
    """Parse method *definitions* (signature block ending with '{') into selectors."""
    out = []
    for block in signature_blocks(text):
        if not block.startswith(sigil) or "{" not in block:
            continue
        m = re.match(rf"{re.escape(sigil)}\s*\([^)]*\)\s*(.*?){{", block)
        if not m:
            continue
        sel = selector_of(m.group(1))
        if sel:
            out.append(sel)
    return out


def main() -> int:
    bad = 0
    header = REBUILD / "RecoveredV4012/classes/AFV4Modules.h"
    impl = REBUILD / "RecoveredV4012/classes/AFV4Modules.m"
    hm = methods(header.read_text(encoding="utf-8"), "-") | methods(header.read_text(encoding="utf-8"), "+")
    im = methods(impl.read_text(encoding="utf-8"), "-") | methods(impl.read_text(encoding="utf-8"), "+")
    missing = sorted(x for x in hm if x not in im)
    extra = sorted(x for x in im if x not in hm and not x.startswith("afv4_"))
    impl_text = impl.read_text(encoding="utf-8")
    defs = definitions(impl_text, "-") + definitions(impl_text, "+")
    dupes = sorted({s for s in defs if defs.count(s) > 1})
    if dupes:
        bad += len(dupes)
        print("FAIL duplicate method definitions in AFV4Modules.m:", dupes)
    if missing:
        bad += len(missing)
        print("FAIL declared-but-not-defined:", missing)
    if extra:
        print("note defined-but-not-declared (allowed for private helpers):", extra)

    mgr_h = REBUILD / "antforest/AntForestManager.h"
    mgr_text = mgr_h.read_text(encoding="utf-8")
    mgr_decl = methods(mgr_text, "-") | methods(mgr_text, "+")
    # properties also count as callable accessors
    for m in re.finditer(r"@property[^\n]*\b([A-Za-z_][A-Za-z0-9_]*);", mgr_text):
        mgr_decl.add(m.group(1))

    body = impl.read_text(encoding="utf-8")
    used = manager_selectors(body)
    # NSObject methods are always available; they are not part of our header.
    ns_object = {
        "respondsToSelector:", "performSelector:", "performSelector:withObject:",
        "performSelector:withObject:afterDelay:", "isKindOfClass:", "isMemberOfClass:",
        "conformsToProtocol:", "valueForKey:", "setValue:forKey:", "description", "class",
        "copy", "mutableCopy", "retain", "release", "autorelease", "self", "hash", "isEqual:",
    }
    unknown = sorted(s for s in used if s not in mgr_decl and s not in ns_object)
    if unknown:
        bad += len(unknown)
        print("FAIL manager selectors not declared in AntForestManager.h:", unknown)

    # manager dot-syntax properties must be declared too.
    mgr_props = {m.group(1) for m in re.finditer(
        r"@property[^\n]*\b([A-Za-z_][A-Za-z0-9_]*);", mgr_text)}
    prop_used = set(re.findall(r"\[\s*AntForestManager\s+sharedInstance\s*\]\.([A-Za-z_][A-Za-z0-9_]*)", body))
    prop_used |= set(re.findall(r"\b(?:manager|mgr|m)\.([A-Za-z_][A-Za-z0-9_]*)", body))
    prop_bad = sorted(p for p in prop_used if p not in mgr_props and p not in mgr_decl)
    if prop_bad:
        bad += len(prop_bad)
        print("FAIL manager properties not declared in AntForestManager.h:", prop_bad)

    # Class's own selector surface (declared methods + header properties).
    class_sel = set(hm) | {m.group(1) for m in re.finditer(
        r"@property[^\n]*\b([A-Za-z_][A-Za-z0-9_]*);", header.read_text(encoding="utf-8"))}

    # self dot-syntax properties / calls must be declared by the class itself.
    self_props = set(re.findall(r"\bself\.([A-Za-z_][A-Za-z0-9_]*)", body))
    own_props = class_sel
    self_bad = sorted(p for p in self_props if p not in own_props)
    if self_bad:
        print("note self. properties not declared (may be NSObject/UIKit):", self_bad)

    self_sels = set()
    for m in re.finditer(r"\[\s*self\s+", body):
        i, d = m.end(), 0
        buf = []
        while i < len(body):
            ch = body[i]
            if ch == "[":
                d += 1
            elif ch == "]":
                if d == 0:
                    break
                d -= 1
            buf.append(ch)
            i += 1
        sel = "".join(buf)
        sel = re.sub(r"\?\s*:", " ? ", sel)
        parts, cur, d = [], "", 0
        for ch in sel:
            if ch == "[":
                d += 1
            elif ch == "]":
                d -= 1
            if ch == ":" and d == 0:
                parts.append(cur)
                cur = ""
            else:
                cur += ch
        parts.append(cur)
        ids = re.findall(r"[A-Za-z_][A-Za-z0-9_]*", parts[0])
        if ids:
            kws = [re.findall(r"[A-Za-z_][A-Za-z0-9_]*", p)[-1] for p in parts[:-1] if re.findall(r"[A-Za-z_][A-Za-z0-9_]*", p)]
            self_sels.add(":".join(kws) + ":" if kws else ids[0])
    self_miss = sorted(s for s in self_sels if s not in (class_sel | im))
    if self_miss:
        bad += len(self_miss)
        print("FAIL [self ...] selectors not defined in AFV4Modules.m:", self_miss)

    # Cross-file: every AFV4Modules selector used from PortEntry must be declared.
    for port in ("PortEntryV3328Merged.m", "PortEntry.m"):
        text = (REBUILD / port).read_text(encoding="utf-8")
        # fallback simple: collect selector tokens up to top-level ']'
        def afv4_sels(text: str) -> set[str]:
            out, i = set(), 0
            for m in re.finditer(r"\[\[AFV4Modules\s+shared\]\s*", text):
                i, d = m.end(), 0
                buf = []
                while i < len(text):
                    ch = text[i]
                    if ch == "[":
                        d += 1
                    elif ch == "]":
                        if d == 0:
                            break
                        d -= 1
                    buf.append(ch)
                    i += 1
                sel = "".join(buf)
                sel = re.sub(r"\?\s*:", " ? ", sel)
                parts, cur, d = [], "", 0
                for ch in sel:
                    if ch == "[":
                        d += 1
                    elif ch == "]":
                        d -= 1
                    if ch == ":" and d == 0:
                        parts.append(cur)
                        cur = ""
                    else:
                        cur += ch
                parts.append(cur)
                kw = [re.findall(r"[A-Za-z_][A-Za-z0-9_]*", p)[-1] for p in parts[:-1] if re.findall(r"[A-Za-z_][A-Za-z0-9_]*", p)]
                if not kw:
                    ids = re.findall(r"[A-Za-z_][A-Za-z0-9_]*", parts[0])
                    if ids:
                        out.add(ids[0])
                else:
                    out.add(":".join(kw) + ":")
            return out
        miss = sorted(s for s in afv4_sels(text) if s not in class_sel)
        if miss:
            bad += len(miss)
            print(f"FAIL {port}: AFV4Modules selectors not declared:", miss)
        else:
            print(f"{port}: AFV4Modules selectors ok ({len(afv4_sels(text))})")
    # Cross-file: every AntForestExtModules selector used elsewhere must be declared
    # in RecoveredV3328/classes/AntForestExtModules.h (the v4 glue in PortEntry).
    ext_h = REBUILD / "RecoveredV3328/classes/AntForestExtModules.h"
    ext_sel = methods(ext_h.read_text(encoding="utf-8"), "-") | methods(ext_h.read_text(encoding="utf-8"), "+")
    for rel in ("PortEntryV3328Merged.m", "PortEntry.m", "antforest/AntForestManagerV3328Merged.m"):
        text = (REBUILD / rel).read_text(encoding="utf-8")
        user_sels = set()
        for m in re.finditer(r"\[\[AntForestExtModules\s+shared\]\s*", text):
            i, d, buf = m.end(), 0, []
            while i < len(text):
                ch = text[i]
                if ch == "[":
                    d += 1
                elif ch == "]":
                    if d == 0:
                        break
                    d -= 1
                buf.append(ch)
                i += 1
            sel = re.sub(r"\?\s*:", " ? ", "".join(buf))
            parts, cur, d = [], "", 0
            for ch in sel:
                if ch == "[":
                    d += 1
                elif ch == "]":
                    d -= 1
                if ch == ":" and d == 0:
                    parts.append(cur)
                    cur = ""
                else:
                    cur += ch
            parts.append(cur)
            kw = [re.findall(r"[A-Za-z_][A-Za-z0-9_]*", p)[-1] for p in parts[:-1] if re.findall(r"[A-Za-z_][A-Za-z0-9_]*", p)]
            if not kw:
                ids = re.findall(r"[A-Za-z_][A-Za-z0-9_]*", parts[0])
                if ids:
                    user_sels.add(ids[0])
            else:
                user_sels.add(":".join(kw) + ":")
        miss = sorted(s for s in user_sels if s not in ext_sel)
        if miss:
            bad += len(miss)
            print(f"FAIL {rel}: AntForestExtModules selectors not declared:", miss)
        else:
            print(f"{rel}: AntForestExtModules selectors ok ({len(user_sels)})")

    print(f"AFV4Modules.h methods={len(hm)} impl={len(im)}; manager selectors used={len(used)}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
