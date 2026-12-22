#!/usr/bin/env bash
set -euo pipefail

EXAMPLE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPEC_ROOT="$(cd "${EXAMPLE_DIR}/../.." && pwd)"
PVL_ROOT="$(cd "${SPEC_ROOT}/.." && pwd)"

PANORAMIC_BIN="${PANORAMIC_BIN:-$(command -v panoramic 2>/dev/null || printf '%s/.local/bin/panoramic' "$HOME")}"
if [[ ! -x "$PANORAMIC_BIN" ]]; then
  echo "error: panoramic CLI not found; build panoramic-go first" >&2
  exit 1
fi

WORK_DIR="${SHOWCASE_OUT_DIR:-$(mktemp -d)}"
CLEANUP_WORK=0
if [[ -z "${SHOWCASE_OUT_DIR:-}" ]]; then
  CLEANUP_WORK=1
fi
trap '[[ "$CLEANUP_WORK" -eq 1 ]] && rm -rf "$WORK_DIR"' EXIT

RAW_SINK="${WORK_DIR}/raw-events.jsonl"
GATES_SINK="${WORK_DIR}/gates.jsonl"
OTLP_FILE="${WORK_DIR}/otlp_traces.json"
PROJECTED_SINK="${WORK_DIR}/projected-events.jsonl"
COMBINED_SINK="${WORK_DIR}/showcase-combined.jsonl"
: > "$RAW_SINK"
: > "$GATES_SINK"

export PANORAMIC_TS_DIST="${PVL_ROOT}/panoramic-ts/dist/index.js"
export PANORAMIC_PY_SRC="${PVL_ROOT}/panoramic-py/src"
export PANORAMIC_RB_LIB="${PVL_ROOT}/panoramic-rb/lib"
export PYTHONPATH="${PANORAMIC_PY_SRC}${PYTHONPATH:+:$PYTHONPATH}"

echo "==> [1/5] Z3 formal verification of journey FSM + cohort isolation"
"$PANORAMIC_BIN" verify z3 --root "$EXAMPLE_DIR"

# Emit gate stamp recording Z3 proof gate
"$PANORAMIC_BIN" gates stamp \
  -work-item "PVL-016" \
  -gate "z3_invariant" \
  -owner "panoramic-verify" \
  -stamped-at "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  -source-kind "tool_log" \
  -source-ref "examples/polyglot-journey/docs/proofs/journey_fsm.smt2" >> "$GATES_SINK"

# Cleanly initialize RAW_SINK using stdin-rich emit for W3C traceparent continuity.
: > "$RAW_SINK"

run_clean_journey() {
  local cohort="$1"
  local journey_id="$2"
  local run_id="$3"
  local trace_id="$4"
  local corr_id="$5"

  local sh_span ts_span py_span rb_span
  if [[ "$cohort" == "control" ]]; then
    sh_span="2000000000000001"; ts_span="2000000000000002"
    py_span="2000000000000003"; rb_span="2000000000000004"
  else
    sh_span="1000000000000001"; ts_span="1000000000000002"
    py_span="1000000000000003"; rb_span="1000000000000004"
  fi

  # Plane 1 & 2: Shell -> Go (`panoramic emit -stdin`)
  python3 - "$journey_id" "$run_id" "$corr_id" "$cohort" "$trace_id" "$sh_span" <<'PY' \
    | PANORAMIC_SINK="$RAW_SINK" "$PANORAMIC_BIN" emit -stdin
import json, sys
j, r, c, cohort, tid, sid = sys.argv[1:]
print(json.dumps({
    "journey_id": j, "run_id": r, "correlation_id": c,
    "workflow_id": "polyglot.showcase", "flow_id": "polyglot.showcase.v1",
    "cohort": cohort,
    "fixture_key": "chaos-payment-reserve" if cohort == "control" else None,
    "checkpoint_id": "checkout.authorize", "stage": "ingress", "component": "panoramic-go",
    "outcome": "ok",
    "boundary": {"pair_id": f"pair-{r}", "role": "ingress", "uri": "go://panoramic-go/checkout"},
    "gate": {"gate_id": "z3_invariant", "disposition": "continued", "owner": "panoramic-verify"},
    "timing": {"duration_ms": 11.2 if cohort == "operational" else 14.8},
    "otel": {"trace_id": tid, "span_id": sid, "traceparent": f"00-{tid}-{sid}-01"},
    "service": {"name": "showcase-go", "namespace": "panoramicviewlabs"},
}))
PY

  export PANORAMIC_SINK="$RAW_SINK"
  export PANORAMIC_JOURNEY_ID="$journey_id"
  export PANORAMIC_RUN_ID="$run_id"
  export PANORAMIC_CORRELATION_ID="$corr_id"
  export PANORAMIC_WORKFLOW_ID="polyglot.showcase"
  export PANORAMIC_FLOW_ID="polyglot.showcase.v1"
  export PANORAMIC_COHORT="$cohort"
  export OTLP_TRACE_ID="$trace_id"

  # Plane 3: TypeScript / Node.js (@panoramicviewlabs/core)
  TRACEPARENT="$(TS_SPAN_ID="$ts_span" node "${EXAMPLE_DIR}/step_ts.mjs")"
  export TRACEPARENT

  # Plane 4: Python (panoramic_view)
  TRACEPARENT="$(PY_SPAN_ID="$py_span" python3 "${EXAMPLE_DIR}/step_py.py")"
  export TRACEPARENT

  # Plane 5: Ruby (panoramic_view)
  TRACEPARENT="$(RB_SPAN_ID="$rb_span" ruby "${EXAMPLE_DIR}/step_rb.rb")"
  export TRACEPARENT
}

echo "==> [2/5] Running polyglot operational journey (Shell -> Go -> TS -> Python -> Ruby)"
run_clean_journey "operational" "j-polyglot-showcase" "run-polyglot-op-01" "aa11bb22cc33dd44ee55ff6677889901" "corr-polyglot-01"

echo "==> [3/5] Running polyglot synthetic/fault journey (cohort=control)"
run_clean_journey "control" "j-polyglot-showcase" "run-polyglot-ctrl-01" "aa11bb22cc33dd44ee55ff6677889902" "corr-polyglot-02"

echo "==> [4/5] Emitting native OTLP traces -> OTel Collector (if up) & projecting via panoramic otel-project"
OTLP_ENDPOINT="${PANORAMIC_OTLP_TRACES_URL:-http://127.0.0.1:4318/v1/traces}"
python3 "${EXAMPLE_DIR}/emit_otlp.py" \
  --in "$RAW_SINK" \
  --out "$OTLP_FILE" \
  --otlp-endpoint "$OTLP_ENDPOINT"

"$PANORAMIC_BIN" otel-project -file "$OTLP_FILE" -out "$PROJECTED_SINK"
projected_count="$(wc -l < "$PROJECTED_SINK" | tr -d ' ')"
echo "    projected ${projected_count} panoramic.event.v1 record(s) from standard OTLP resourceSpans"

if [[ "$projected_count" -lt 8 ]]; then
  echo "error: expected at least 8 projected events, got ${projected_count}" >&2
  exit 1
fi

echo "==> [5/5] Verifying panoramic-pg SQL projection (panoramic ingest-pg -otlp)"
"$PANORAMIC_BIN" ingest-pg -otlp -file "$OTLP_FILE" -dry-run > "${WORK_DIR}/ingest.sql"
grep -q "panoramic.runs" "${WORK_DIR}/ingest.sql"
grep -q "panoramic.observations" "${WORK_DIR}/ingest.sql"

if command -v psql >/dev/null 2>&1 && psql -w -d my -Atc "SELECT 1 FROM information_schema.schemata WHERE schema_name='panoramic'" 2>/dev/null | grep -q '^1$'; then
  {
    printf 'BEGIN;\n'
    sed '/^[[:space:]]*BEGIN;[[:space:]]*$/d;/^[[:space:]]*COMMIT;[[:space:]]*$/d' "${WORK_DIR}/ingest.sql"
    printf "SELECT cohort || '|' || checkpoint_id || '|' || round(p50_duration_ms::numeric,1) FROM panoramic.v_cohort_calibration WHERE workflow_id = 'polyglot.showcase' ORDER BY cohort, checkpoint_id;\n"
    printf "SELECT boundary_pair_id || '|closed=' || is_closed FROM panoramic.v_boundary_pairs WHERE boundary_pair_id LIKE 'pair-run-polyglot%%' ORDER BY boundary_pair_id;\n"
    printf 'ROLLBACK;\n'
  } > "${WORK_DIR}/pg_verify.sql"
  psql -w -v ON_ERROR_STOP=1 -At -d my -f "${WORK_DIR}/pg_verify.sql" | grep -E '^(operational|control|pair-)'
  echo "    PostgreSQL (my) panoramic views & cohort isolation verified."
fi

cat "$PROJECTED_SINK" "$GATES_SINK" > "$COMBINED_SINK"
if [[ -n "${SHOWCASE_BUNDLE_OUT:-}" ]]; then
  cp "$COMBINED_SINK" "$SHOWCASE_BUNDLE_OUT"
  echo "    wrote viewer bundle -> ${SHOWCASE_BUNDLE_OUT}"
fi

echo "PASS: Container-free polyglot + native OTLP showcase completed cleanly."
