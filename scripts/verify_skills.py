#!/usr/bin/env python3
"""Validate canonical PVL skills in spec/.agents/skills/."""

from __future__ import annotations

import os
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent.parent
SKILLS_DIR = ROOT / ".agents" / "skills"
REQUIRED_SKILLS = ("panoramic-view", "system-cartography")


def main() -> int:
    errors: list[str] = []
    for name in REQUIRED_SKILLS:
        skill = SKILLS_DIR / name / "SKILL.md"
        if not skill.is_file():
            errors.append(f"missing canonical skill: {skill}")
            continue
        text = skill.read_text(encoding="utf-8")
        if not text.startswith("---\n"):
            errors.append(f"{name}: SKILL.md missing YAML frontmatter")
        if f"name: {name}" not in text:
            errors.append(f"{name}: SKILL.md frontmatter missing 'name: {name}'")
        if "\u2014" in text:
            errors.append(f"{name}: SKILL.md contains disallowed em-dash (U+2014)")

    zdots_root = Path(os.environ.get("ZDOTDIR", os.path.expanduser("~/.config/zsh")))
    zdots_pv = zdots_root / ".agents" / "skills" / "panoramic-view" / "SKILL.md"
    spec_pv = SKILLS_DIR / "panoramic-view" / "SKILL.md"
    if zdots_pv.is_file() and spec_pv.is_file():
        if zdots_pv.read_text(encoding="utf-8") != spec_pv.read_text(encoding="utf-8"):
            errors.append(
                f"panoramic-view skill drifted between spec ({spec_pv}) and zdots ({zdots_pv})"
            )

    if errors:
        for e in errors:
            print(f"FAIL: {e}", file=sys.stderr)
        return 1

    print(f"Canonical skills valid ({len(REQUIRED_SKILLS)} skills verified).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
