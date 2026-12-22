# 4-Stage Proof & Teaching Lab (`make proof-lab`)

A sequential, zero-container, 15-minute lab demonstrating how **Panoramic View Labs** and native **OpenTelemetry** prove both runtime behavior and team observability literacy:

1. **Stage 1: Time-to-First-Trace (`cohort=control`)**: Emits a W3C `traceparent` trace tagged `cohort=control`, pushes live OTLP to `127.0.0.1:4318` (if running), projects via `panoramic otel-project`, and stamps the elapsed onboarding time with `panoramic gates stamp`.
2. **Stage 2: Boundary Fault Drill (Silent Drop vs. Closed Pair)**: Models an unallowlisted proxy stripping `traceparent` after `ingress`, proving PostgreSQL `panoramic.v_boundary_pairs` flags `is_closed=false` (open seam) while a remediated run closes `ingress` <-> `egress` (`is_closed=true`).
3. **Stage 3: Zero-Lock-In Stock OpenTelemetry Proof**: Emits a plain OTLP `ExportTraceServiceRequest` JSON payload using only Python stdlib (importing **no** `panoramic-*` library, using only standard `panoramic.*` span attributes) and joins the same journey inside `panoramic.v_run_waterfall` while `v_cohort_calibration` stays isolated from `control`.
4. **Stage 4: Stewardship Receipt & Viewer Export**: Validates all events against `schemas/panoramic.event.v1.schema.json`, writes `panoramic.gate.v1` stewardship receipts, and exports a combined JSONL bundle loadable in `@panoramicviewlabs/core/ui` (`/viewer/`).

## Run

```sh
make proof-lab
```
