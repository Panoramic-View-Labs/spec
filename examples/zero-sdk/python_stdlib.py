import json, os, time, urllib.request

end_ns = time.time_ns()
start_ns = end_ns - 27_000_000

payload = json.dumps({
    "resourceSpans": [{
        "resource": {"attributes": [{"key": "service.name", "value": {"stringValue": "zero-sdk-python"}}]},
        "scopeSpans": [{"spans": [{
            "traceId": "4bf92f3577b34da6a3ce929d0e0e4736", "spanId": "3333444455556666",
            "name": "risk.gate", "kind": 1,
            "startTimeUnixNano": str(start_ns), "endTimeUnixNano": str(end_ns),
            "status": {"code": 1},
            "attributes": [
                {"key": "panoramic.journey.id", "value": {"stringValue": "j-zero-sdk"}},
                {"key": "panoramic.run.id", "value": {"stringValue": "run-zero-sdk-01"}},
                {"key": "panoramic.workflow.id", "value": {"stringValue": "zero_sdk.cookbook"}},
                {"key": "panoramic.cohort", "value": {"stringValue": "control"}},
                {"key": "panoramic.gate.id", "value": {"stringValue": "risk_check"}},
                {"key": "panoramic.gate.disposition", "value": {"stringValue": "continued"}},
            ],
        }]}],
    }]
})
if ep := os.environ.get("OTEL_EXPORTER_OTLP_TRACES_URL"):
    urllib.request.urlopen(urllib.request.Request(ep, data=payload.encode(), headers={"Content-Type": "application/json"}), timeout=2)
print(payload)
