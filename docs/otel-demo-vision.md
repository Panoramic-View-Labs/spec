# Long-Term Showcase: Native OpenTelemetry & Polyglot Integration

The core **Panoramic View Labs (`PVL`)** validation target is demonstrating how standard **OpenTelemetry** pipelines (`otel-collector`, W3C `traceparent`, OTLP `resourceSpans`, and Jaeger) unify with **Panoramic View** concepts across a **polyglot stack** (**Shell**, **Go**, **TypeScript/Node.js**, **Python**, **Ruby**, and **PostgreSQL**) plus formal verification (**Z3** and **D2**).

## Repivot: Value Goal Before Container Packaging

`open-telemetry/opentelemetry-demo` (Astronomy Shop via `docker compose`) was previously explored as a showcase host (`PVL-014`). Because container runtimes and multi-gigabyte image fleets are incidental packaging rather than the architectural value, **all container-requiring targets (`PVL-014`) are pinned** under `containers-pinned`, and the active showcase runs **100% bare-metal and zero-container** ([`examples/polyglot-journey`](../examples/polyglot-journey/run.sh), tracked as `PVL-016`).

## Concepts Demonstrated Beyond Standard OTel

1. **Durable Journey Continuity (`panoramic.journey.id`, `run.id`, `correlation.id`)**:
   Link shell gates, Go execution, TypeScript handoffs, Python enrichment, Ruby settlement, and async queues under one stable `journey_id` across process and trace boundaries.
2. **Cohort-Isolated Calibration (`panoramic.cohort`)**:
   Tag synthetic probes and chaos/fault-injection runs with `cohort = "control"` and `fixture_key`, proving operationally via `panoramic.v_cohort_calibration` and `@panoramicviewlabs/core/ui` that synthetic/fault runs never pollute `operational` baselines.
3. **Boundary Pairs & Intersection Hubs (`panoramic.boundary.*`, `panoramic.catalog.v1`)**:
   Map shared choke points (`pg://my`, `otlp://127.0.0.1:4318`, `solid_queue://...`) as explicit intersection hubs with paired `ingress` / `egress` / `handoff` / `error` markers.
4. **Native OTel Collector Projection (`panoramic otel-project`, `panoramic ingest-pg -otlp`)**:
   Send vanilla OTLP spans carrying `panoramic.*` attributes through standard OTel Collector pipelines to **Jaeger** and `file` exporter JSONL, then project directly into `panoramic.event.v1` / `panoramic-pg` (`panoramic` schema) without custom SDK lock-in or collector forks.
5. **Formal Verification & Cartography (`panoramic.proof.v1`, Z3 `.smt2`, D2)**:
   Pair D2 topology maps and `catalog.v1` anchors with Z3 invariants checked via `panoramic verify z3`.
6. **`Gates and Waits` (`panoramic.gate.v1`)**:
   Unify Z3 verification gates, approval waits, and policy dispositions with runtime telemetry in PostgreSQL and `@panoramicviewlabs/core/ui`.

## Education & Shared Learning Mission (Why Native OTel & Bare-Metal First)

This showcase directly reflects Mike Hall's enterprise **OpenTelemetry Working Group (OTel WG)**, **Geekfest@OMF** (49+ weekly teaching sessions), and **Software Craftsmanship McHenry County (SCMC)** practice: small, low-ceremony scratch demonstrations (`127.0.0.1:4318` OTLP spans, standard W3C `traceparent` headers, and open mental models) build cross-squad understanding and psychological safety far faster than heavy vendor agents or multi-gigabyte container infrastructure.

## Pinned Optional Container Variant (`PVL-014`)

If a Docker/Compose environment is later provisioned, the same four runtime adapters (`checkout` Go, `payment`/`frontend` TS, `email` Ruby, `recommendation`/`load-generator` Python) and `otel-collector` projection rules can still mount onto upstream `open-telemetry/opentelemetry-demo` via a thin `docker-compose.override.yml` without changing any `spec` schemas or CLI contracts.
