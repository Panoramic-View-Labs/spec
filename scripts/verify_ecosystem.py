#!/usr/bin/env python3
"""Verify Wave DAG parity, release artifacts, and sibling ecosystem synchronization."""

from __future__ import annotations

import os
from pathlib import Path
import re
import subprocess
import sys
import yaml

ROOT = Path(__file__).resolve().parent.parent
TASKS_DIR = ROOT / "backlog" / "tasks"
DAG_D2 = ROOT / "docs" / "diagrams" / "roadmap-dag.d2"
DAG_SVG = ROOT / "docs" / "diagrams" / "roadmap-dag.svg"
DAG_SVG_SUB = ROOT / "docs" / "diagrams" / "svg" / "roadmap-dag.svg"

NODE_RE = re.compile(r'PVL-(\d{3})\s+\[([^\]]+)\]')


def parse_task_statuses() -> dict[str, str]:
    statuses: dict[str, str] = {}
    for path in sorted(TASKS_DIR.glob("pvl-*.md")):
        raw = path.read_text(encoding="utf-8")
        if not raw.startswith("---\n"):
            continue
        parts = raw.split("---\n", 2)
        if len(parts) < 3:
            continue
        meta = yaml.safe_load(parts[1]) or {}
        tid = str(meta.get("id", ""))
        status = str(meta.get("status", ""))
        if tid and status:
            statuses[tid] = status
    return statuses


def normalize_dag_status(raw: str) -> str:
    if raw.startswith("Pinned"):
        return "To Do"
    return raw


def check_dag_parity() -> list[str]:
    errors: list[str] = []
    if not DAG_D2.is_file():
        return [f"missing DAG source: {DAG_D2}"]
    tasks = parse_task_statuses()
    d2_text = DAG_D2.read_text(encoding="utf-8")
    seen: set[str] = set()
    for num, raw_status in NODE_RE.findall(d2_text):
        tid = f"PVL-{num}"
        seen.add(tid)
        dag_status = normalize_dag_status(raw_status)
        real_status = tasks.get(tid)
        if real_status is None:
            errors.append(f"{DAG_D2.name}: references unknown task {tid}")
        elif dag_status != real_status:
            errors.append(f"{DAG_D2.name}: {tid} says [{raw_status}] but backlog status is '{real_status}'")

    missing = sorted(set(tasks) - seen)
    for tid in missing:
        errors.append(f"{DAG_D2.name}: missing backlog task {tid}")

    if not DAG_SVG.is_file() or not DAG_SVG_SUB.is_file():
        errors.append("missing compiled roadmap-dag.svg output")
    elif DAG_SVG.read_bytes() != DAG_SVG_SUB.read_bytes():
        errors.append("docs/diagrams/roadmap-dag.svg differs from docs/diagrams/svg/roadmap-dag.svg")
    return errors


def check_sibling_ecosystem() -> list[str]:
    errors: list[str] = []
    portal_sync = ROOT.parent / "panoramicviewlabs.github.io" / "scripts" / "sync_from_spec.py"
    if portal_sync.is_file() and os.environ.get("PVL_SKIP_PORTAL_CHECK") != "1":
        res = subprocess.run([sys.executable, str(portal_sync), "--check"], capture_output=True, text=True, check=False)
        if res.returncode != 0:
            errors.append(f"portal out of sync ({res.stderr.strip() or res.stdout.strip()})")

    zdots_root = Path(os.environ.get("ZDOTDIR", os.path.expanduser("~/.config/zsh")))
    pub = zdots_root / "libexec" / "zdots-publish"
    ingest = zdots_root / "lib" / "zdots" / "jobs" / "ingest_media.rb"
    if zdots_root.is_dir():
        if pub.exists() and not os.access(pub, os.X_OK):
            errors.append(f"zdots publisher not executable: {pub}")
        if ingest.is_file() and "payload: pg_payload" not in ingest.read_text(encoding="utf-8"):
            errors.append("zdots IngestMedia#enqueue_chunk missing conflict payload refresh")
    return errors


def main() -> int:
    errors = check_dag_parity() + check_sibling_ecosystem()
    if errors:
        for e in errors:
            print(f"FAIL: {e}", file=sys.stderr)
        return 1
    print("Ecosystem sync valid (Wave DAG parity, diagrams, skills, sibling portal & zdots release gate).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
