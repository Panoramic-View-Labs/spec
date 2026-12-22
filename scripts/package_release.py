#!/usr/bin/env python3
"""Package versioned Panoramic View semconv, schemas, and generated targets."""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import tarfile
import tempfile
import yaml

ROOT = Path(__file__).resolve().parent.parent
SEMCONV_PATH = ROOT / "semconv" / "panoramic.yaml"


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def git_revision() -> str:
    res = subprocess.run(
        ["git", "-C", str(ROOT), "rev-parse", "HEAD"],
        capture_output=True,
        text=True,
        check=False,
    )
    return res.stdout.strip() if res.returncode == 0 else "unknown"


def package(out_dir: Path, version: str | None = None) -> tuple[Path, Path]:
    semconv = yaml.safe_load(SEMCONV_PATH.read_text(encoding="utf-8"))
    ver = version or f"v{semconv['schema_version']}"

    bundle_dir = out_dir / f"panoramic-spec-{ver}"
    if bundle_dir.exists():
        shutil.rmtree(bundle_dir)
    bundle_dir.mkdir(parents=True, exist_ok=True)

    for rel_dir in ("semconv", "schemas", "generated"):
        src = ROOT / rel_dir
        dst = bundle_dir / rel_dir
        shutil.copytree(src, dst)

    rel_files = sorted(
        p.relative_to(bundle_dir).as_posix()
        for p in bundle_dir.rglob("*")
        if p.is_file()
    )
    checksum_lines = [
        f"{sha256_file(bundle_dir / rel)}  {rel}" for rel in rel_files
    ]
    (bundle_dir / "checksums.sha256").write_text(
        "\n".join(checksum_lines) + "\n", encoding="utf-8"
    )

    manifest = {
        "package": "panoramic-spec",
        "version": ver,
        "semconv_schema_version": semconv["schema_version"],
        "git_revision": git_revision(),
        "built_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "file_count": len(rel_files),
        "files": {rel: sha256_file(bundle_dir / rel) for rel in rel_files},
    }
    (bundle_dir / "manifest.json").write_text(
        json.dumps(manifest, indent=2) + "\n", encoding="utf-8"
    )

    tar_path = out_dir / f"panoramic-spec-{ver}.tar.gz"
    with tarfile.open(tar_path, "w:gz") as tar:
        tar.add(bundle_dir, arcname=bundle_dir.name)

    return bundle_dir, tar_path


def main() -> int:
    parser = argparse.ArgumentParser(description="Package semconv/schema release artifacts.")
    parser.add_argument("--out-dir", default=str(ROOT / "dist"), help="Output directory")
    parser.add_argument("--version", default=None, help="Explicit release tag/version")
    parser.add_argument("--check", action="store_true", help="Verify packaging in a temp directory")
    args = parser.parse_args()

    if args.check:
        with tempfile.TemporaryDirectory(prefix="panoramic-spec-pkg-") as tmp:
            bundle_dir, tar_path = package(Path(tmp), version=args.version)
            assert (bundle_dir / "manifest.json").is_file()
            assert (bundle_dir / "checksums.sha256").is_file()
            assert tar_path.is_file() and tar_path.stat().st_size > 0
            print(f"Release packaging check passed ({tar_path.name}).")
        return 0

    out_dir = Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    bundle_dir, tar_path = package(out_dir, version=args.version)
    print(f"Built {tar_path} from {bundle_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
