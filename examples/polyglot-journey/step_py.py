from __future__ import annotations

import os
import sys
import uuid
from pathlib import Path

py_src = os.environ.get("PANORAMIC_PY_SRC")
if py_src and Path(py_src).is_dir():
    sys.path.insert(0, py_src)

from panoramic_view import build_event, from_env, sink_from_env


def main() -> int:
    carrier = from_env()
    cohort = "control" if carrier.cohort == "control" else "operational"
    trace_id = os.environ.get("OTLP_TRACE_ID", uuid.uuid4().hex)
    span_id = os.environ.get("PY_SPAN_ID", uuid.uuid4().hex[:16])
    traceparent = f"00-{trace_id}-{span_id}-01"

    attrs = carrier.apply_to_event({
        "journey_id": carrier.journey_id or "j-polyglot-demo",
        "run_id": carrier.run_id or str(uuid.uuid4()),
        "workflow_id": carrier.workflow_id or "polyglot.showcase",
        "flow_id": carrier.flow_id or "polyglot.showcase.v1",
        "cohort": cohort,
        "fixture_key": "chaos-payment-reserve" if cohort == "control" else None,
        "checkpoint_id": "fraud.score",
        "stage": "enrich",
        "component": "panoramic-py",
        "outcome": "error" if cohort == "control" else "ok",
        "error_code": "SIMULATED_POLICY_HOLD" if cohort == "control" else None,
        "boundary": {
            "pair_id": f"pair-{carrier.run_id}",
            "role": "error" if cohort == "control" else "checkpoint",
            "uri": "py://panoramic-py/fraud",
        },
        "gate": {
            "gate_id": "risk_threshold",
            "disposition": "held" if cohort == "control" else "continued",
            "reason_code": "synthetic_fault" if cohort == "control" else "score_within_limit",
            "owner": "panoramic-py",
        },
        "timing": {
            "duration_ms": 340.0 if cohort == "control" else 29.4,
            "handoff_latency_ms": 6.1,
        },
        "otel": {
            "trace_id": trace_id,
            "span_id": span_id,
            "traceparent": traceparent,
        },
        "service": {"name": "showcase-py", "namespace": "panoramicviewlabs"},
    })
    sink_from_env().emit(build_event(**attrs))
    print(traceparent)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
