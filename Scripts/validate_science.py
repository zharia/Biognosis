#!/usr/bin/env python3
"""Validate Biognosis scientific metadata using only the Python standard library."""
from __future__ import annotations
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REFERENCES = ROOT / "Science" / "References" / "references.json"
CLAIMS = ROOT / "Science" / "Evidence" / "claims.json"
EVIDENCE_STATUSES = {"established", "supported", "contested", "preliminary", "hypothetical", "assumption", "refuted"}
FORMALISATION_STATUSES = {"not_started", "proposed", "specified", "partial", "proved", "computationally_certified", "scientifically_reviewed", "deprecated"}


def load_json(path: Path):
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except FileNotFoundError as exc:
        raise ValueError(f"Missing required file: {path.relative_to(ROOT)}") from exc
    except json.JSONDecodeError as exc:
        raise ValueError(f"Invalid JSON in {path.relative_to(ROOT)} at line {exc.lineno}, column {exc.colno}: {exc.msg}") from exc


def unique_ids(records, label):
    seen = set()
    for record in records:
        identifier = record.get("id")
        if not isinstance(identifier, str) or not identifier.strip():
            raise ValueError(f"{label}: every record must have a non-empty string id")
        if identifier in seen:
            raise ValueError(f"{label}: duplicate id {identifier}")
        seen.add(identifier)
    return seen


def main() -> int:
    try:
        references = load_json(REFERENCES)
        claims = load_json(CLAIMS)
        if not isinstance(references, list) or not isinstance(claims, list):
            raise ValueError("Reference and claim registers must be JSON arrays")
        reference_ids = unique_ids(references, "references")
        unique_ids(claims, "claims")
        for ref in references:
            for field in ("title", "type", "status", "url"):
                if not isinstance(ref.get(field), str) or not ref[field].strip():
                    raise ValueError(f"{ref['id']}: missing or empty {field}")
            if not ref["url"].startswith(("https://", "http://")):
                raise ValueError(f"{ref['id']}: URL must be HTTP(S)")
        for claim in claims:
            identifier = claim["id"]
            for field in ("statement", "domain", "scope", "limitations", "review_status"):
                if not isinstance(claim.get(field), str) or not claim[field].strip():
                    raise ValueError(f"{identifier}: missing or empty {field}")
            if claim.get("evidence_status") not in EVIDENCE_STATUSES:
                raise ValueError(f"{identifier}: invalid evidence_status")
            if claim.get("formalisation_status") not in FORMALISATION_STATUSES:
                raise ValueError(f"{identifier}: invalid formalisation_status")
            for field in ("references", "contradicting_references"):
                values = claim.get(field)
                if not isinstance(values, list):
                    raise ValueError(f"{identifier}: {field} must be an array")
                unknown = sorted(set(values) - reference_ids)
                if unknown:
                    raise ValueError(f"{identifier}: unknown {field}: {', '.join(unknown)}")
            for field in ("support_types", "lean_declarations"):
                if not isinstance(claim.get(field), list):
                    raise ValueError(f"{identifier}: {field} must be an array")
        print(f"Scientific metadata valid: {len(references)} references, {len(claims)} claims.")
        return 0
    except (ValueError, TypeError) as exc:
        print(f"Metadata validation failed: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
