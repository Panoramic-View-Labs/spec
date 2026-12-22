#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPEC_ROOT="$(cd "${DIR}/../.." && pwd)"
PANORAMIC_BIN="${PANORAMIC_BIN:-$(command -v panoramic 2>/dev/null || printf '%s/.local/bin/panoramic' "$HOME")}"
OTELCOL_BIN="${OTELCOL_BIN:-$(command -v otelcol-contrib 2>/dev/null || printf '%s/.local/bin/otelcol-contrib' "$HOME")}"

if [[ -x "$OTELCOL_BIN" ]]; then
  echo "==> [1/3] Validating OTel Collector OTTL & tail-sampling configs with $(basename "$OTELCOL_BIN")"
  "$OTELCOL_BIN" validate --config="file:${DIR}/otel-collector-edge.yaml"
  "$OTELCOL_BIN" validate --config="file:${DIR}/otel-collector-tail.yaml"
else
  echo "==> [1/3] Skipping otelcol-contrib validate (binary not found)"
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
OTLP_ALL="${TMP_DIR}/otlp.jsonl"
PROJECTED="${TMP_DIR}/events.jsonl"

echo "==> [2/3] Running all 5 zero-SDK language emitters"
{
  bash "${DIR}/curl_otlp.sh"
  go run "${DIR}/go_stdlib.go"
  node "${DIR}/node_stdlib.mjs"
  python3 "${DIR}/python_stdlib.py"
  ruby "${DIR}/ruby_stdlib.rb"
} > "$OTLP_ALL"

echo "==> [3/3] Projecting via panoramic otel-project and validating Draft 2020-12 schema"
"$PANORAMIC_BIN" otel-project -file "$OTLP_ALL" -out "$PROJECTED"
count="$(wc -l < "$PROJECTED" | tr -d ' ')"
[[ "$count" -eq 5 ]] || { echo "expected 5 projected events, got $count" >&2; exit 1; }

uv run --quiet --project "$SPEC_ROOT" python - "$SPEC_ROOT" "$PROJECTED" <<'PY'
import json, sys
from pathlib import Path
import jsonschema

spec = Path(sys.argv[1])
schema = json.loads((spec / "schemas/panoramic.event.v1.schema.json").read_text())
services = []
for line in Path(sys.argv[2]).read_text().splitlines():
    if line.strip():
        ev = json.loads(line)
        jsonschema.validate(ev, schema)
        services.append(ev["service"]["name"])
print("Validated zero-SDK emitters:", ", ".join(services))
PY
