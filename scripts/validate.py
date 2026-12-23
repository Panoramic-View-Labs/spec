#!/usr/bin/env python3
"""Validate semconv registry, JSON Schemas, fixtures, and generated code."""

from __future__ import annotations

import json
from pathlib import Path
import subprocess
import sys
import jsonschema
from jsonschema import Draft202012Validator, FormatChecker
import yaml

ROOT = Path(__file__).resolve().parent.parent
SEMCONV_PATH = ROOT / "semconv" / "panoramic.yaml"
SCHEMAS_DIR = ROOT / "schemas"
FIXTURES_DIR = ROOT / "fixtures"

VALID_TYPES = {"string", "int", "double", "boolean"}
VALID_REQUIREMENTS = {"required", "recommended", "opt_in"}


def validate_semconv() -> list[str]:
    errors: list[str] = []
    data = yaml.safe_load(SEMCONV_PATH.read_text(encoding="utf-8"))
    if data.get("namespace") != "panoramic":
        errors.append("semconv namespace must be 'panoramic'")

    seen_ids: set[str] = set()
    for group in data.get("groups", []):
        gid = group.get("id", "<missing>")
        for attr in group.get("attributes", []):
            aid = attr.get("id", "")
            if not aid.startswith("panoramic."):
                errors.append(f"{gid}: attribute '{aid}' must use 'panoramic.' prefix")
            if aid in seen_ids:
                errors.append(f"duplicate attribute id: {aid}")
            seen_ids.add(aid)

            if attr.get("type") not in VALID_TYPES:
                errors.append(f"{aid}: invalid type {attr.get('type')!r}")
            if attr.get("requirement_level") not in VALID_REQUIREMENTS:
                errors.append(f"{aid}: invalid requirement_level {attr.get('requirement_level')!r}")
            if "metric_label_allowed" not in attr or not isinstance(attr["metric_label_allowed"], bool):
                errors.append(f"{aid}: metric_label_allowed boolean is required")

            if gid == "panoramic.identity" and attr.get("metric_label_allowed") is not False:
                errors.append(f"{aid}: identity attributes must set metric_label_allowed: false")

    if not seen_ids:
        errors.append("no attributes defined in semconv/panoramic.yaml")
    return errors


def load_schemas() -> dict[str, dict]:
    schemas: dict[str, dict] = {}
    for path in sorted(SCHEMAS_DIR.glob("*.schema.json")):
        schema = json.loads(path.read_text(encoding="utf-8"))
        Draft202012Validator.check_schema(schema)
        key = path.name.replace(".schema.json", "")
        schemas[key] = schema
    return schemas


def schema_for_fixture(path: Path, schemas: dict[str, dict]) -> dict:
    for key, schema in schemas.items():
        if path.name.startswith(key):
            return schema
    raise KeyError(f"no schema matches fixture {path.name}")


def validate_fixtures(schemas: dict[str, dict]) -> list[str]:
    errors: list[str] = []
    valid_files = sorted((FIXTURES_DIR / "valid").glob("*.json"))
    invalid_files = sorted((FIXTURES_DIR / "invalid").glob("*.json"))

    if not valid_files:
        errors.append("no valid fixtures found")
    if not invalid_files:
        errors.append("no invalid fixtures found")

    for path in valid_files:
        schema = schema_for_fixture(path, schemas)
        instance = json.loads(path.read_text(encoding="utf-8"))
        validator = Draft202012Validator(schema, format_checker=FormatChecker())
        errs = sorted(validator.iter_errors(instance), key=lambda e: list(e.path))
        for err in errs:
            errors.append(f"valid fixture {path.name} failed: {err.message}")
        if path.name.startswith("panoramic.catalog.v1") and not errs:
            errors.extend(validate_catalog_semantics(path.name, instance))

    for path in invalid_files:
        schema = schema_for_fixture(path, schemas)
        instance = json.loads(path.read_text(encoding="utf-8"))
        validator = Draft202012Validator(schema, format_checker=FormatChecker())
        errs = list(validator.iter_errors(instance))
        if not errs:
            errors.append(f"invalid fixture {path.name} unexpectedly passed validation")

    return errors


def validate_catalog_semantics(name: str, instance: dict) -> list[str]:
    errors: list[str] = []
    community_ids = {c["id"] for c in instance.get("communities", [])}
    domain_ids = {d["id"] for d in instance.get("domains", [])}
    for domain in instance.get("domains", []):
        if domain["community_id"] not in community_ids:
            errors.append(f"{name}: domain {domain['id']} references unknown community {domain['community_id']}")
    for asset in instance.get("assets", []):
        if asset["domain_id"] not in domain_ids:
            errors.append(f"{name}: asset {asset['id']} references unknown domain {asset['domain_id']}")
        for src in asset.get("sources", []):
            if src["start_line"] > src["end_line"]:
                errors.append(f"{name}: asset {asset['id']} has start_line > end_line in {src['path']}")
    return errors


def main() -> int:
    errors: list[str] = []
    errors.extend(validate_semconv())

    try:
        schemas = load_schemas()
    except jsonschema.SchemaError as exc:
        print(f"Schema error: {exc}", file=sys.stderr)
        return 1

    errors.extend(validate_fixtures(schemas))

    res = subprocess.run([sys.executable, str(ROOT / "scripts" / "generate.py"), "--check"], check=False)
    if res.returncode != 0:
        errors.append("generated files are stale (run scripts/generate.py)")

    pkg = subprocess.run([sys.executable, str(ROOT / "scripts" / "package_release.py"), "--check"], check=False)
    if pkg.returncode != 0:
        errors.append("release packaging check failed")

    skills = subprocess.run([sys.executable, str(ROOT / "scripts" / "verify_skills.py")], check=False)
    if skills.returncode != 0:
        errors.append("canonical skills check failed")

    eco = subprocess.run([sys.executable, str(ROOT / "scripts" / "verify_ecosystem.py")], check=False)
    if eco.returncode != 0:
        errors.append("ecosystem sync verification failed")

    if errors:
        for err in errors:
            print(f"FAIL: {err}", file=sys.stderr)
        return 1

    print(
        f"OK: semconv valid, {len(schemas)} schemas valid, "
        f"{len(list((FIXTURES_DIR / 'valid').glob('*.json')))} valid + "
        f"{len(list((FIXTURES_DIR / 'invalid').glob('*.json')))} invalid fixtures verified, codegen fresh."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
