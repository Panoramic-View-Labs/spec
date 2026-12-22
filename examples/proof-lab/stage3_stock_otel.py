"""Stage 3: Zero-lock-in proof. Emit pure OpenTelemetry OTLP JSON using Python
stdlib only (no panoramic_* SDK imported), carrying standard panoramic.*
semantic attributes so `panoramic otel-project` merges it into the journey.
"""
from __future__ import annotations

import argparse
import json
import time
import urllib.error
import urllib.request
from pathlib import Path


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    ap.add_argument("--journey-id", default="j-proof-lab")
    ap.add_argument("--run-id", default="run-lab-remediated")
    ap.add_argument("--trace-id", default="cc11dd22ee33ff44556677889900aabb")
    ap.add_argument("--otlp-endpoint", default="")
    args = ap.parse_args()

    end_ns = time.time_ns()
    start_ns = end_ns - 24_500_000  # 24.5 ms

    otlp_payload = {
        "resourceSpans": [
            {
                "resource": {
                    "attributes": [
                        {"key": "service.name", "value": {"stringValue": "stock-otel-worker"}},
                        {"key": "service.namespace", "value": {"stringValue": "proof-lab"}},
                    ]
                },
                "scopeSpans": [
                    {
                        "scope": {"name": "zero-sdk-otel-stdlib", "version": "1.0.0"},
                        "spans": [
                            {
                                "traceId": args.trace_id,
                                "spanId": "aa22bb33cc44dd55",
                                "name": "ledger.post",
                                "kind": 1,
                                "startTimeUnixNano": str(start_ns),
                                "endTimeUnixNano": str(end_ns),
                                "status": {"code": 1},
                                "attributes": [
                                    {"key": "panoramic.journey.id", "value": {"stringValue": args.journey_id}},
                                    {"key": "panoramic.run.id", "value": {"stringValue": args.run_id}},
                                    {"key": "panoramic.workflow.id", "value": {"stringValue": "proof_lab.boundary_drill"}},
                                    {"key": "panoramic.flow.id", "value": {"stringValue": "proof_lab.boundary_drill.v1"}},
                                    {"key": "panoramic.cohort", "value": {"stringValue": "operational"}},
                                    {"key": "panoramic.checkpoint.id", "value": {"stringValue": "ledger.post"}},
                                    {"key": "panoramic.stage", "value": {"stringValue": "settle"}},
                                    {"key": "panoramic.component", "value": {"stringValue": "stock-otel"}},
                                    {"key": "panoramic.gate.id", "value": {"stringValue": "stock_otel_conformance"}},
                                    {"key": "panoramic.gate.disposition", "value": {"stringValue": "continued"}},
                                    {"key": "panoramic.gate.owner", "value": {"stringValue": "team-peer"}},
                                ],
                            }
                        ],
                    }
                ],
            }
        ]
    }

    Path(args.out).write_text(json.dumps(otlp_payload, indent=2) + "\n", encoding="utf-8")

    if args.otlp_endpoint:
        req = urllib.request.Request(
            args.otlp_endpoint,
            data=json.dumps(otlp_payload).encode("utf-8"),
            headers={"Content-Type": "application/json"},
            method="POST",
        )
        try:
            with urllib.request.urlopen(req, timeout=2.0):
                pass
        except (urllib.error.URLError, TimeoutError, OSError):
            pass

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
