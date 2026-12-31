#!/usr/bin/env python3
"""Verify the pinned Lean toolchain and reviewed Lake dependency graph."""
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
toolchain = (ROOT / "lean-toolchain").read_text(encoding="utf-8").strip()
manifest = json.loads((ROOT / "lake-manifest.json").read_text(encoding="utf-8"))

expected_toolchain = "leanprover/lean4:v4.37.1"
expected_direct = {
    "mathlib": ("v4.37.1", "https://github.com/leanprover-community/mathlib4.git"),
    "Physlib": (
        "cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39",
        "https://github.com/leanprover-community/physlib.git",
    ),
}
reviewed_licenses = {
    "mathlib": "Apache-2.0",
    "Physlib": "Apache-2.0",
    "plausible": "Apache-2.0",
    "LeanSearchClient": "Apache-2.0",
    "importGraph": "Apache-2.0",
    "proofwidgets": "Apache-2.0",
    "aesop": "Apache-2.0",
    "Qq": "Apache-2.0",
    "batteries": "Apache-2.0",
    "Cli": "MIT",
}

errors = []
if toolchain != expected_toolchain:
    errors.append(f"unexpected Lean toolchain: {toolchain}")

packages = {p["name"]: p for p in manifest.get("packages", [])}
if set(packages) != set(reviewed_licenses):
    errors.append(
        "dependency set changed: "
        f"expected {sorted(reviewed_licenses)}, found {sorted(packages)}"
    )

for name, (expected_rev, expected_url) in expected_direct.items():
    package = packages.get(name)
    if package is None:
        errors.append(f"missing direct dependency: {name}")
        continue
    if package.get("url") != expected_url:
        errors.append(f"{name}: unexpected source URL {package.get('url')}")
    if package.get("inputRev") != expected_rev:
        errors.append(
            f"{name}: expected input revision {expected_rev}, "
            f"found {package.get('inputRev')}"
        )

for name, package in packages.items():
    if not re.fullmatch(r"[0-9a-f]{40}", package.get("rev", "")):
        errors.append(f"{name}: missing immutable 40-character resolved revision")
    if name not in reviewed_licenses:
        errors.append(f"{name}: licence has not been reviewed")

if manifest.get("fixedToolchain") is not True:
    errors.append("Lake manifest does not mark the toolchain as fixed")

if errors:
    print("Dependency assurance audit failed:")
    print("\n".join(errors))
    raise SystemExit(1)

print(
    f"Dependency assurance audit passed: {toolchain}; "
    f"{len(packages)} immutable dependencies; direct pins and reviewed licences match."
)
