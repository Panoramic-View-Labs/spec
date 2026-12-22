#!/usr/bin/env bash
set -euo pipefail

payload='{
  "resourceSpans": [{
    "resource": {"attributes": [{"key": "service.name", "value": {"stringValue": "zero-sdk-curl"}}]},
    "scopeSpans": [{"spans": [{
      "traceId": "4bf92f3577b34da6a3ce929d0e0e4736",
      "spanId": "00f067aa0ba902b7",
      "name": "edge.ingress",
      "kind": 1,
      "startTimeUnixNano": "1766435000000000000",
      "endTimeUnixNano": "1766435000018000000",
      "status": {"code": 1},
      "attributes": [
        {"key": "panoramic.journey.id", "value": {"stringValue": "j-zero-sdk"}},
        {"key": "panoramic.run.id", "value": {"stringValue": "run-zero-sdk-01"}},
        {"key": "panoramic.workflow.id", "value": {"stringValue": "zero_sdk.cookbook"}},
        {"key": "panoramic.cohort", "value": {"stringValue": "control"}},
        {"key": "panoramic.boundary.pair_id", "value": {"stringValue": "pair-zero-sdk"}},
        {"key": "panoramic.boundary.role", "value": {"stringValue": "ingress"}}
      ]
    }]}]
  }]
}'

if [[ -n "${OTEL_EXPORTER_OTLP_TRACES_URL:-}" ]]; then
  curl -sfS -H "Content-Type: application/json" -d "$payload" "$OTEL_EXPORTER_OTLP_TRACES_URL" >/dev/null
fi
printf '%s\n' "$payload"
