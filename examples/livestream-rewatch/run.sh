#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPEC_ROOT="$(cd "${DIR}/../.." && pwd)"
PANORAMIC_BIN="${PANORAMIC_BIN:-$(command -v panoramic 2>/dev/null || printf '%s/.local/bin/panoramic' "$HOME")}"
PYTHON_CMD="${PYTHON_CMD:-}"

if [[ -z "$PYTHON_CMD" ]]; then
  if command -v uv >/dev/null 2>&1; then
    PYTHON_CMD="uv run --quiet --project ${SPEC_ROOT} python"
  else
    PYTHON_CMD="python3"
  fi
fi

print_chapters() {
  cat <<'EOF'
Panoramic View Labs - Livestream & Rewatch Chapters
  --chapter 1   Act 3: Semconv cardinality rules, 5 JSON Schemas & fixture parity
  --chapter 2   Act 2: Silent 4% cookie-overflow drop (open=1) vs healed (closed=1) + control cohort
  --chapter 3   Act 4: Zero-SDK 5-language stdlib OTLP -> panoramic otel-project
  --chapter 4   Act 5: Z3 formal state-machine & cohort invariant proof (unsat)
  --chapter 5   Act 6: Full 4-stage Proof Lab (make proof-lab)
  --chapter 6   Act 7: Wave 7 interrupt schema & <2 KB Evidence Brief size budget check
  --chapter 7   Act 8: Pavel & System Cartography skills aggregator & catalog verification
  --chapter 8   Act 9: Full spec conformance & release packaging validation (make validate)
  --all         Run chapters 1 through 8 sequentially
EOF
}

require_panoramic() {
  if [[ ! -x "$PANORAMIC_BIN" ]]; then
    echo "error: panoramic CLI not found at $PANORAMIC_BIN (build panoramicviewlabs/panoramic-go first)" >&2
    exit 1
  fi
}

chapter_1() {
  echo "==> [Chapter 1 / Act 3] Validating semconv, cardinality guards & Draft 2020-12 schemas"
  $PYTHON_CMD - "$SPEC_ROOT" <<'PY'
import sys, yaml
from pathlib import Path
spec = Path(sys.argv[1])
semconv = yaml.safe_load((spec / "semconv/panoramic.yaml").read_text(encoding="utf-8"))
id_attrs = [a["id"] for g in semconv["groups"] if g["id"] == "panoramic.identity" for a in g["attributes"]]
print("Identity attrs (metric_label_allowed=false):", ", ".join(id_attrs))
PY
  $PYTHON_CMD "${SPEC_ROOT}/scripts/validate.py"
}

chapter_2() {
  require_panoramic
  echo "==> [Chapter 2 / Act 2] Emitting silent drop (open=1), healed pair (closed=1) & control probe"
  local tmp_file
  tmp_file="$(mktemp)"

  $PYTHON_CMD - <<'PY' | while IFS= read -r line; do
import json, uuid
from datetime import datetime, timezone

now = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
events = [
    {
        "schema_version": "panoramic.event.v1",
        "observation_id": str(uuid.uuid4()),
        "observed_at": now,
        "journey_id": "j-cookie-overflow-case",
        "run_id": "run-case-silent-drop",
        "workflow_id": "checkout.application",
        "flow_id": "checkout.application.v2",
        "cohort": "operational",
        "checkpoint_id": "gateway.ingress",
        "outcome": "ok",
        "boundary": {"pair_id": "pair-case-drop", "role": "ingress"},
        "service": {"name": "gateway"},
    },
    {
        "schema_version": "panoramic.event.v1",
        "observation_id": str(uuid.uuid4()),
        "observed_at": now,
        "journey_id": "j-cookie-overflow-case",
        "run_id": "run-case-healed",
        "workflow_id": "checkout.application",
        "flow_id": "checkout.application.v2",
        "cohort": "operational",
        "checkpoint_id": "gateway.ingress",
        "outcome": "ok",
        "boundary": {"pair_id": "pair-case-healed", "role": "ingress"},
        "service": {"name": "gateway"},
    },
    {
        "schema_version": "panoramic.event.v1",
        "observation_id": str(uuid.uuid4()),
        "observed_at": now,
        "journey_id": "j-cookie-overflow-case",
        "run_id": "run-case-healed",
        "workflow_id": "checkout.application",
        "flow_id": "checkout.application.v2",
        "cohort": "operational",
        "checkpoint_id": "application.signed",
        "outcome": "ok",
        "boundary": {"pair_id": "pair-case-healed", "role": "egress"},
        "service": {"name": "checkout-worker"},
    },
    {
        "schema_version": "panoramic.event.v1",
        "observation_id": str(uuid.uuid4()),
        "observed_at": now,
        "journey_id": "j-cookie-overflow-control",
        "run_id": "run-control-probe-01",
        "workflow_id": "checkout.application",
        "flow_id": "checkout.application.v2",
        "cohort": "control",
        "checkpoint_id": "cookie.boundary.guard",
        "outcome": "fail",
        "boundary": {"pair_id": "pair-control-01", "role": "error"},
        "service": {"name": "control-canary"},
    },
]
for ev in events:
    print(json.dumps(ev))
PY
    printf '%s\n' "$line" | PANORAMIC_SINK="$tmp_file" "$PANORAMIC_BIN" emit -stdin
  done

  $PYTHON_CMD - "$tmp_file" <<'PY'
import json, sys
from collections import defaultdict
pairs = defaultdict(list)
rows = [json.loads(line) for line in open(sys.argv[1], encoding="utf-8") if line.strip()]
for r in rows:
    b = r.get("boundary", {})
    pairs[(r["cohort"], b.get("pair_id"))].append((r["run_id"], b.get("role"), r["outcome"]))
for (cohort, pid), events in pairs.items():
    roles = {e[1] for e in events}
    if "ingress" in roles and ("egress" in roles or "error" in roles):
        status = "CLOSED"
    elif "error" in roles:
        status = "INTERRUPT (GUARD)"
    else:
        status = "OPEN (SILENT DROP)"
    print(f"  cohort={cohort:11s} pair_id={pid:16s} status={status:18s} events={events}")
PY
  rm -f "$tmp_file"
}

chapter_3() {
  require_panoramic
  echo "==> [Chapter 3 / Act 4] Running 5 zero-SDK stdlib emitters + OTel Collector validation"
  bash "${SPEC_ROOT}/examples/zero-sdk/verify.sh"
}

chapter_4() {
  require_panoramic
  echo "==> [Chapter 4 / Act 5] Running Z3 pre-deploy formal verification"
  "$PANORAMIC_BIN" verify z3 --root "${SPEC_ROOT}/examples/polyglot-journey"
}

chapter_5() {
  require_panoramic
  echo "==> [Chapter 5 / Act 6] Running full 4-stage Proof Lab"
  bash "${SPEC_ROOT}/examples/proof-lab/run.sh"
}

chapter_6() {
  echo "==> [Chapter 6 / Act 7] Validating Wave 7 interrupt semantics & <2 KB Evidence Brief budget"
  $PYTHON_CMD - "$SPEC_ROOT" <<'PY'
import json, sys
from pathlib import Path
import jsonschema

spec = Path(sys.argv[1])
schema = json.loads((spec / "schemas/panoramic.event.v1.schema.json").read_text(encoding="utf-8"))
sample = json.loads((spec / "fixtures/valid/panoramic.event.v1.interrupt-exception.json").read_text(encoding="utf-8"))
jsonschema.validate(sample, schema)

brief = {
    "schema": "evidence_brief.v1",
    "journey_id": sample["journey_id"],
    "run_id": sample["run_id"],
    "cohort": sample["cohort"],
    "checkpoint_id": sample["checkpoint_id"],
    "boundary": sample.get("boundary"),
    "interrupt": sample.get("exception"),
}
payload = json.dumps(brief, separators=(",", ":"))
assert len(payload.encode("utf-8")) < 2048, "Evidence Brief exceeded 2 KB budget"
print(f"Interrupt schema valid; distilled Evidence Brief size = {len(payload.encode('utf-8'))} bytes (< 2048)")
PY
}

chapter_7() {
  echo "==> [Chapter 7 / Act 8] Verifying Pavel & System Cartography skill manifests + catalog fixture"
  $PYTHON_CMD "${SPEC_ROOT}/scripts/verify_skills.py"
  $PYTHON_CMD - "$SPEC_ROOT" <<'PY'
import json, sys
from pathlib import Path
import jsonschema

spec = Path(sys.argv[1])
skills = json.loads((spec / "skills.json").read_text(encoding="utf-8"))
print("Skills install (skills CLI):", skills["install"]["skills_cli"])
print("Skills install (Claude plugin):", skills["install"]["claude_marketplace"])
schema = json.loads((spec / "schemas/panoramic.catalog.v1.schema.json").read_text(encoding="utf-8"))
cat = json.loads((spec / "fixtures/valid/panoramic.catalog.v1.sample.json").read_text(encoding="utf-8"))
jsonschema.validate(cat, schema)
print(f"Catalog verified: {len(cat['assets'])} anchored assets")
PY
}

chapter_8() {
  echo "==> [Chapter 8 / Act 9] Full conformance check (semconv, schemas, fixtures, codegen, skills, packaging)"
  $PYTHON_CMD "${SPEC_ROOT}/scripts/validate.py"
}

run_chapter() {
  case "$1" in
    1) chapter_1 ;;
    2) chapter_2 ;;
    3) chapter_3 ;;
    4) chapter_4 ;;
    5) chapter_5 ;;
    6) chapter_6 ;;
    7) chapter_7 ;;
    8) chapter_8 ;;
    *) echo "Unknown chapter '$1' (expected 1..8)" >&2; exit 2 ;;
  esac
}

case "${1:---all}" in
  --list) print_chapters ;;
  --chapter)
    [[ $# -ge 2 ]] || { echo "Usage: $0 --chapter <1..8>" >&2; exit 2; }
    run_chapter "$2"
    ;;
  --all)
    for c in 1 2 3 4 5 6 7 8; do
      run_chapter "$c"
      echo
    done
    echo "Livestream rewatch suite complete (all 8 runnable chapters passed)."
    ;;
  -h|--help) print_chapters ;;
  *)
    echo "Unknown option: $1" >&2
    print_chapters >&2
    exit 2
    ;;
esac
