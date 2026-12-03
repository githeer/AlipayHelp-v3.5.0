"""Tiny helper: split Objective-C source into method bodies.

A method starts on a line beginning with `- (` / `-( ` and ends before the next
such line or before a file-level boundary (`@end`, `#pragma mark`, `static`,
`#import`, `NSString *`, `@implementation`).

Signatures may span several lines (`- (void)a:(id)x\n          b:(id)y {`), so the
dict key is a *normalized selector* built from the keywords before each `:`.
"""
from __future__ import annotations

import re

BOUNDARY_PREFIXES = (
    "- (",
    "-(",
    "@end",
    "#pragma mark",
    "#import",
    "static ",
    "NSString *",
    "BOOL ",
    "NSInteger ",
    "NSArray",
    "NSDictionary",
    "@implementation",
    "@interface",
)

_SEL_KEYWORD = re.compile(r"[A-Za-z_][A-Za-z0-9_]*\s*:")


def selector_of(signature: str) -> str:
    """`- (void)a:(id)x b:(id)y` -> `a:b:`; `- (void)foo` -> `foo`."""
    head = signature.split("{")[0]
    keywords = [m.group(0).rstrip(": \t").strip() for m in _SEL_KEYWORD.finditer(head)]
    if keywords:
        return ":".join(keywords) + ":"
    # zero-argument: last identifier before ';' or end
    tail = re.sub(r"\s*;.*", "", head)
    words = re.findall(r"[A-Za-z_][A-Za-z0-9_]*", tail)
    return words[-1] if words else head


def method_bodies(src: str) -> dict[str, str]:
    lines = src.splitlines(keepends=True)
    bodies: dict[str, str] = {}
    current: list[str] | None = None

    def flush() -> None:
        nonlocal current
        if current is None:
            return
        text = "".join(current)
        bodies[selector_of(text)] = text
        current = None

    for line in lines:
        if line.startswith(BOUNDARY_PREFIXES):
            flush()
            if line.startswith("- (") or line.startswith("-("):
                current = [line]
        elif current is not None:
            current.append(line)
    flush()
    return bodies


def body_for(selector: str, bodies: dict[str, str]) -> str | None:
    if selector in bodies:
        return bodies[selector]
    cleaned = re.sub(r"\s+", "", selector)
    for key, body in bodies.items():
        if re.sub(r"\s+", "", key) == cleaned:
            return body
    return None
