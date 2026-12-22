# Long-Term Showcase: OpenTelemetry Astronomy Shop Integration

A primary long-term validation and demonstration target for **Panoramic View Labs (`PVL`)** is a thin integration overlay on the OpenTelemetry community Astronomy Shop Demo (`open-telemetry/opentelemetry-demo`).

## Why the OTel Demo Fits

The upstream demo already exercises a polyglot stack matching PVL's primary runtime targets—**Go** (`checkout`), **TypeScript/Node.js** (`payment`, `frontend`), **Ruby** (`email`), and **Python** (`recommendation`, `load-generator`)—alongside **Kafka**, **PostgreSQL**, **Flagd**, **OTel Collector**, **Jaeger**, **Prometheus**, and **Grafana**.

## Concepts Demonstrated Beyond Standard OTel

1. **Durable Journey Continuity (`panoramic.journey.id`, `run.id`, `correlation.id`)**:
   Link checkout, async Kafka settlement, email dispatch, and later retry/reconciliation runs under one stable `journey_id` across trace boundaries.
2. **Cohort-Isolated Calibration (`panoramic.cohort`)**:
   Tag Python Locust `load-generator` traffic and `flagd` fault-injection runs (`paymentFailure`, etc.) with `cohort = "control"` and `fixture_key`, proving operationally that synthetic/chaos runs never pollute `operational` baselines.
3. **Boundary Pairs & Intersection Hubs (`panoramic.boundary.*`, `panoramic.catalog.v1`)**:
   Map shared choke points (`kafka://orders`, `pg://accounting`, `grpc://checkout`) as explicit intersection hubs with paired `ingress` / `egress` / `handoff` / `error` markers.
4. **OTel Collector Routing**:
   Route spans and logs carrying `panoramic.journey.id` through standard OTel Collector pipelines into `panoramic-pg` (`panoramic.event.v1`) without forking upstream OTel Collector or upstream demo services.
5. **Formal Verification & Cartography (`panoramic.proof.v1`)**:
   Pair D2 architecture maps and catalog source-line anchors with Z3 `.smt2` invariants over the order/payment/shipping state machine.
6. **`Gates and Waits` (`panoramic.gate.v1`)**:
   Connect fault detection, PR fixes, CI checks, and rollout gates on the same timeline.

## Integration Shape

Maintain a thin overlay repository (rather than a long-lived upstream fork) combining:
- `docker-compose.override.yml` pinning the upstream demo images/services.
- Minimal `panoramic-*` SDK instrumentation in the 4 target services (Go, TS, Ruby, Python).
- `panoramic-pg` + `panoramic-ui` sidecars mounted beside Jaeger (`:16686`) and Grafana for direct side-by-side comparison.
