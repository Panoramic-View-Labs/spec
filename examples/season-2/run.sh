#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPEC_ROOT="$(cd "${LAB_DIR}/../.." && pwd)"

if [[ "${1:-}" == "--list" ]]; then
  cat <<'EOF'
Season 2 Runnable Labs (Wave 5-6):
  S2E1: Causal Ordering, Transition Seams & Span Links
  S2E2: Dead-Man Timeout Sweeper Closing Silent Hangs
  S2E3: Zero-SDK Collector Tail-Based Retention Policies
  S2E4: Narrative Contracts & panoramic diff Conformance
EOF
  exit 0
fi

PANORAMIC_BIN="${PANORAMIC_BIN:-$(command -v panoramic 2>/dev/null || printf '%s/.local/bin/panoramic' "$HOME")}"
if [[ ! -x "$PANORAMIC_BIN" ]]; then
  echo "error: panoramic CLI not found; build panoramic-go first" >&2
  exit 1
fi

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

S1_EVENTS="${WORK_DIR}/s2e1-causal.jsonl"
S2_EVENTS="${WORK_DIR}/s2e2-hang.jsonl"
S2_SWEPT="${WORK_DIR}/s2e2-swept.jsonl"
CATALOG="${SPEC_ROOT}/fixtures/valid/panoramic.catalog.v1.sample.json"

echo "==> [S2E1] Causal Ordering & Shared Transition Seam"
PANORAMIC_SINK="$S1_EVENTS" "$PANORAMIC_BIN" emit -stdin <<'EOF'
{"journey_id":"j-season2-causal","run_id":"run-s2-transition-01","correlation_id":"corr-s2-01","workflow_id":"workflow/checkout.transition","flow_id":"checkout.transition.v2","cohort":"control","checkpoint_id":"state_a.commit_and_handoff","causal_seq":1,"outcome":"ok","boundary":{"pair_id":"pair-s2-handoff","role":"ingress"},"service":{"name":"checkout-actor"}}
EOF

PANORAMIC_SINK="$S1_EVENTS" "$PANORAMIC_BIN" emit -stdin <<'EOF'
{"journey_id":"j-season2-causal","run_id":"run-s2-transition-01","correlation_id":"corr-s2-01","workflow_id":"workflow/checkout.transition","flow_id":"checkout.transition.v2","cohort":"control","checkpoint_id":"state_b.verified_egress","causal_seq":2,"outcome":"ok","boundary":{"pair_id":"pair-s2-handoff","role":"egress"},"service":{"name":"ledger-sink"}}
EOF
echo "    emitted $(wc -l < "$S1_EVENTS" | tr -d ' ') paired seam event(s)"

echo "==> [S2E2] Dead-Man Timeout Sweeper (Closing Silent Hang Past TTL)"
cat > "$S2_EVENTS" <<'EOF'
{"schema_version":"panoramic.event.v1","observation_id":"01a2a5d5-71b7-7721-b700-000000000001","observed_at":"2026-12-23T00:00:00Z","journey_id":"j-s2-hang","run_id":"run-s2-hang-01","workflow_id":"workflow/ztranscribe.v1","flow_id":"ztranscribe.v1","cohort":"control","checkpoint_id":"transcription.canonical_ingress","attempt":1,"outcome":"ok","boundary":{"pair_id":"pair-s2-hang","role":"ingress"},"service":{"name":"ztranscribe-worker"}}
EOF
"$PANORAMIC_BIN" sweep -file "$S2_EVENTS" -ttl 5m -now "2026-12-23T00:10:00Z" > "$S2_SWEPT"
echo "    swept $(wc -l < "$S2_SWEPT" | tr -d ' ') stale open pair(s) -> boundary.dead_man_timeout"
cat "$S2_SWEPT" >> "$S2_EVENTS"
if [[ -s "$WORK_DIR/s2e2-second-pass" ]]; then rm -f "$WORK_DIR/s2e2-second-pass"; fi
"$PANORAMIC_BIN" sweep -file "$S2_EVENTS" -ttl 5m -now "2026-12-23T00:11:00Z" > "$WORK_DIR/s2e2-second-pass"
if [[ -s "$WORK_DIR/s2e2-second-pass" ]]; then
  echo "error: expected idempotent zero open pairs after sweep" >&2
  exit 1
fi
echo "    confirmed idempotent 0 open pairs on re-sweep"

echo "==> [S2E3] Zero-SDK Tail-Based Collector Policy Check"
TAIL_CFG="${SPEC_ROOT}/examples/zero-sdk/otel-collector-tail.yaml"
if [[ ! -f "$TAIL_CFG" ]]; then
  echo "error: missing $TAIL_CFG" >&2
  exit 1
fi
grep -q "retain-control-cohort" "$TAIL_CFG"
grep -q "retain-non-ok-outcomes" "$TAIL_CFG"
echo "    verified tail-sampling policy invariants in $(basename "$TAIL_CFG")"

echo "==> [S2E4] Narrative Contracts & panoramic diff Conformance"
uv run --quiet python -c '
import json
from pathlib import Path
from jsonschema import Draft202012Validator, FormatChecker
schema = json.loads(Path("schemas/panoramic.catalog.v1.schema.json").read_text())
doc = json.loads(Path("fixtures/valid/panoramic.catalog.v1.sample.json").read_text())
errs = list(Draft202012Validator(schema, format_checker=FormatChecker()).iter_errors(doc))
assert not errs, errs
print("    verified narrative assumptions & non_goals against Draft 2020-12 catalog schema")
'
"$PANORAMIC_BIN" diff -catalog "$CATALOG" -events "$S2_EVENTS"

echo "PASS: Season 2 runnable labs (S2E1-S2E4) verified cleanly."
