"""Stage 2: Demonstrate how an unclosed ingress boundary surfaces as an open seam
(vs silently vanishing under naive HTTP 200 status checks), then prove remediation.
"""
from __future__ import annotations

import argparse
import json
from datetime import datetime, timezone
from pathlib import Path


def now_iso() -> str:
    return datetime.now(timezone.utc).isoformat().replace("+00:00", "Z")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    ts = now_iso()
    events = [
        # Open seam: ingress recorded, downstream proxy drops traceparent/session -> no egress/error
        {
            "schema_version": "panoramic.event.v1",
            "observation_id": "0194f200-0002-7000-8000-000000000001",
            "observed_at": ts,
            "journey_id": "j-proof-lab",
            "run_id": "run-lab-silent-drop",
            "workflow_id": "proof_lab.boundary_drill",
            "flow_id": "proof_lab.boundary_drill.v1",
            "cohort": "control",
            "fixture_key": "proxy-header-strip",
            "checkpoint_id": "gateway.ingress",
            "stage": "ingress",
            "component": "edge-gateway",
            "attempt": 1,
            "outcome": "ok",
            "boundary": {
                "pair_id": "pair-lab-drop",
                "role": "ingress",
                "uri": "https://edge.example.test/checkout",
            },
            "timing": {"duration_ms": 14.0},
            "service": {"name": "edge-proxy", "namespace": "proof-lab"},
        },
        # Remediated run: ingress -> rescued middleware error -> explicit closure
        {
            "schema_version": "panoramic.event.v1",
            "observation_id": "0194f200-0002-7000-8000-000000000002",
            "observed_at": ts,
            "journey_id": "j-proof-lab",
            "run_id": "run-lab-remediated",
            "workflow_id": "proof_lab.boundary_drill",
            "flow_id": "proof_lab.boundary_drill.v1",
            "cohort": "operational",
            "checkpoint_id": "gateway.ingress",
            "stage": "ingress",
            "component": "edge-gateway",
            "attempt": 1,
            "outcome": "ok",
            "boundary": {
                "pair_id": "pair-lab-fixed",
                "role": "ingress",
                "uri": "https://edge.example.test/checkout",
            },
            "timing": {"duration_ms": 9.5},
            "service": {"name": "edge-proxy", "namespace": "proof-lab"},
        },
        {
            "schema_version": "panoramic.event.v1",
            "observation_id": "0194f200-0002-7000-8000-000000000003",
            "observed_at": ts,
            "journey_id": "j-proof-lab",
            "run_id": "run-lab-remediated",
            "workflow_id": "proof_lab.boundary_drill",
            "flow_id": "proof_lab.boundary_drill.v1",
            "cohort": "operational",
            "checkpoint_id": "session.commit",
            "stage": "settle",
            "component": "session-store",
            "attempt": 1,
            "outcome": "ok",
            "boundary": {
                "pair_id": "pair-lab-fixed",
                "role": "egress",
                "uri": "pg://panoramic/sessions",
            },
            "timing": {"duration_ms": 18.2, "handoff_latency_ms": 3.1},
            "service": {"name": "core-rails", "namespace": "proof-lab"},
        },
    ]

    with Path(args.out).open("w", encoding="utf-8") as fh:
        for ev in events:
            fh.write(json.dumps(ev, separators=(",", ":")) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
