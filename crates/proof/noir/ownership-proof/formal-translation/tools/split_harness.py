#!/usr/bin/env python3
"""Split formal_harness.nr into one package per #[formal] function."""
import re
import shutil
import sys
from pathlib import Path

BASE = Path.home() / "nave-work" / "ownership-proof-formal"
OUT = Path.home() / "nave-work" / "split"

src = (BASE / "src" / "formal_harness.nr").read_text().splitlines(keepends=True)

# Header: everything before the first section banner ("// ---").
first_banner = next(i for i, l in enumerate(src) if l.startswith("// ---"))
header = "".join(src[:first_banner])

# Chunks: from each section banner / #[formal] up to the next banner or EOF.
# A chunk may contain leading comments; the fn name is taken from the first
# `fn <name>(` after a `#[formal]` line.
formal_idx = [i for i, l in enumerate(src) if l.strip() == "#[formal]"]
chunks = []
for n, i in enumerate(formal_idx):
    # walk back over the contiguous comment block that precedes the attribute
    start = i
    while start > 0 and (src[start - 1].startswith("//") or src[start - 1].strip() == ""):
        start -= 1
    end = formal_idx[n + 1] if n + 1 < len(formal_idx) else len(src)
    # trim the next chunk's leading comments off this chunk's tail
    if n + 1 < len(formal_idx):
        e = end
        while e > i and (src[e - 1].startswith("//") or src[e - 1].strip() == ""):
            e -= 1
        end = e
    body = "".join(src[start:end])
    m = re.search(r"^fn (\w+)\(", "".join(src[i:end]), re.M)
    name = m.group(1)
    chunks.append((name, body))

OUT.mkdir(parents=True, exist_ok=True)
for name, body in chunks:
    pkg = OUT / name
    if pkg.exists():
        shutil.rmtree(pkg)
    shutil.copytree(BASE, pkg)
    (pkg / "src" / "formal_harness.nr").write_text(header + "\n" + body)
    manifest = (pkg / "Nargo.toml").read_text()
    manifest = manifest.replace('name = "ownership_proof_formal"', f'name = "split_{name}"')
    (pkg / "Nargo.toml").write_text(manifest)
    print(name)
