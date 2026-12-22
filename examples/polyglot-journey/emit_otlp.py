"""Convert showcase panoramic.event.v1 JSONL into a W3C-linked OTLP
ExportTraceServiceRequest JSON payload and optionally push it to a local
bare-metal OTel Collector HTTP receiver (127.0.0.1:4318/v1/traces).
"""
from __future__ import annotations

import argparse
import json
import sys
import urllib.error
import urllib.request
from datetime import datetime
from pathlib import Path
from typing import Any


def to_unix_nano(ts_iso: str) -> str:
    dt = datetime.fromisoformat(ts_iso.replace("Z", "+00:00"))
    return str(int(dt.timestamp() * 1_000_000_000))


def attr_kv(key: str, val: Any) -> dict[str, Any]:
    if isinstance(val, bool):
        return {"key": key, "value": {"boolValue": val}}
    if isinstance(val, int):
        return {"key": key, "value": {"intValue": str(val)}}
    if isinstance(val, float):
        return {"key": key, "value": {"doubleValue": val}}
    return {"key": key, "value": {"stringValue": str(val)}}


def events_to_otlp(events: list[dict[str, Any]]) -> dict[str, Any]:
    by_service: dict[str, list[dict[str, Any]]] = {}
    parent_by_run: dict[str, str] = {}

    for idx, ev in enumerate(events):
        if ev.get("schema_version") != "panoramic.event.v1":
            continue
        svc = (ev.get("service") or {}).get("name") or "unknown"
        otel = ev.get("otel") or {}
        trace_id = (otel.get("trace_id") or f"{idx+1:032x}").lower()
        span_id = (otel.get("span_id") or f"{idx+1:016x}").lower()
        run_id = str(ev.get("run_id") or trace_id)

        end_ns = int(to_unix_nano(ev["observed_at"]))
        dur_ms = float(((ev.get("timing") or {}).get("duration_ms")) or 10.0)
        start_ns = max(0, end_ns - int(dur_ms * 1_000_000))

        attrs = [
            attr_kv("panoramic.journey.id", ev["journey_id"]),
            attr_kv("panoramic.run.id", ev["run_id"]),
            attr_kv("panoramic.workflow.id", ev["workflow_id"]),
            attr_kv("panoramic.flow.id", ev["flow_id"]),
            attr_kv("panoramic.cohort", ev["cohort"]),
            attr_kv("panoramic.checkpoint.id", ev["checkpoint_id"]),
            attr_kv("panoramic.outcome", ev["outcome"]),
        ]
        for k, attr_k in (
            ("correlation_id", "panoramic.correlation.id"),
            ("stage", "panoramic.stage"),
            ("component", "panoramic.component"),
            ("fixture_key", "panoramic.fixture.key"),
            ("error_code", "panoramic.error_code"),
        ):
            if ev.get(k):
                attrs.append(attr_kv(attr_k, ev[k]))

        if isinstance(ev.get("boundary"), dict):
            b = ev["boundary"]
            attrs.append(attr_kv("panoramic.boundary.role", b["role"]))
            if b.get("pair_id"):
                attrs.append(attr_kv("panoramic.boundary.pair_id", b["pair_id"]))
            if b.get("uri"):
                attrs.append(attr_kv("panoramic.boundary.uri", b["uri"]))

        if isinstance(ev.get("gate"), dict):
            g = ev["gate"]
            attrs.append(attr_kv("panoramic.gate.id", g["gate_id"]))
            attrs.append(attr_kv("panoramic.gate.disposition", g["disposition"]))
            if g.get("reason_code"):
                attrs.append(attr_kv("panoramic.gate.reason_code", g["reason_code"]))
            if g.get("owner"):
                attrs.append(attr_kv("panoramic.gate.owner", g["owner"]))

        span: dict[str, Any] = {
            "traceId": trace_id,
            "spanId": span_id,
            "name": f"{ev['workflow_id']}/{ev['checkpoint_id']}",
            "kind": 1,
            "startTimeUnixNano": str(start_ns),
            "endTimeUnixNano": str(end_ns),
            "attributes": attrs,
            "status": {"code": 2 if ev.get("outcome") == "error" else 1},
        }
        if run_id in parent_by_run:
            span["parentSpanId"] = parent_by_run[run_id]
        parent_by_run[run_id] = span_id

        by_service.setdefault(svc, []).append(span)

    resource_spans = []
    for svc_name, spans in by_service.items():
        resource_spans.append({
            "resource": {
                "attributes": [
                    attr_kv("service.name", svc_name),
                    attr_kv("service.namespace", "panoramicviewlabs"),
                    attr_kv("deployment.environment.name", "bare-metal-showcase"),
                ]
            },
            "scopeSpans": [
                {
                    "scope": {"name": "panoramicviewlabs.showcase", "version": "0.1.0"},
                    "spans": spans,
                }
            ],
        })
    return {"resourceSpans": resource_spans}


def post_otlp(endpoint: str, payload: dict[str, Any]) -> bool:
    data = json.dumps(payload).encode("utf-8")
    req = urllib.request.Request(
        endpoint,
        data=data,
        headers={"Content-Type": "application/json"},
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=2.0) as resp:
            return 200 <= resp.status < 300
    except (urllib.error.URLError, TimeoutError, OSError):
        return False


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--in", dest="inp", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--otlp-endpoint", default="")
    args = ap.parse_args()

    events = [
        json.loads(line)
        for line in Path(args.inp).read_text(encoding="utf-8").splitlines()
        if line.strip()
    ]
    payload = events_to_otlp(events)
    Path(args.out).write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")

    if args.otlp_endpoint:
        ok = post_otlp(args.otlp_endpoint, payload)
        status = "pushed live" if ok else "collector offline (skipped live push)"
        print(f"[otlp] {len(payload['resourceSpans'])} service resourceSpans -> {args.out} ({status})", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
