# Zero-SDK Cookbook & OTel Collector OTTL Recipes

Everything in this directory uses **zero** `panoramic-*` SDK imports, relying only on language standard libraries, `curl`, and standard OpenTelemetry `transform` processor (OTTL) configuration.

## Files

- `otel-collector-edge.yaml`: Collector-edge OTTL rules classifying `panoramic.cohort` (`operational` vs. `control`) and `panoramic.boundary.role` without touching app code.
- `otel-collector-tail.yaml`: Collector tail-based sampling policy retaining `100%` of `control` probes, error outcomes, and error boundary markers while sampling happy traffic.
- `curl_otlp.sh`: Pure `curl` + JSON OTLP trace span (`stdout` or `http://127.0.0.1:4318/v1/traces`).
- `go_stdlib.go`: Go stdlib (`encoding/json`, `net/http`) OTLP span emitter.
- `node_stdlib.mjs`: Node.js ESM (`crypto`, `fetch`) OTLP span emitter.
- `python_stdlib.py`: Python stdlib (`json`, `urllib.request`) OTLP span emitter.
- `ruby_stdlib.rb`: Ruby stdlib (`json`, `net/http`) OTLP span emitter.
- `verify.sh`: Validates `otel-collector-edge.yaml` with `otelcol-contrib validate`, runs all 5 language emitters, projects each through `panoramic otel-project`, and checks Draft 2020-12 schema conformance.
