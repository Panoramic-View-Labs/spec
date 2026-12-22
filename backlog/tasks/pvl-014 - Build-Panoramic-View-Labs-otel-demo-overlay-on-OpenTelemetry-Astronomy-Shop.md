---
id: PVL-014
title: Build panoramicviewlabs/otel-demo overlay on OpenTelemetry Astronomy Shop
status: To Do
assignee: []
created_date: '2026-12-22T17:54:36Z'
updated_date: '2026-12-22T20:41:13Z'
field_updated_at:
  content: '2026-12-22T20:41:13.350Z'
  labels: '2026-12-22T20:41:13.350Z'
labels:
  - wave4
  - showcase
  - containers-pinned
milestone: m-3
dependencies:
  - PVL-004
  - PVL-005
  - PVL-006
  - PVL-007
  - PVL-008
  - PVL-012
  - PVL-015
priority: medium
type: feature
ordinal: 99000
workflow_history:
  - at: '2026-12-22T17:54:36Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Create thin docker-compose overlay on open-telemetry/opentelemetry-demo instrumenting checkout (Go), payment/frontend (TS), email (Ruby), and recommendation/load-generator (Python) with flagd cohort=control isolation, Kafka/PG intersection hubs, Z3 order invariants, and panoramic-pg + panoramic-ui alongside Jaeger/Grafana.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 docker compose up runs upstream demo alongside panoramic-pg and panoramic-ui
- [ ] #2 Locust + flagd chaos runs are isolated as cohort=control without polluting operational p95s
- [ ] #3 Z3 proof certificate and catalog.json anchors verify order/payment/shipping state invariants
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Pinned on optional Docker Compose upstream open-telemetry/opentelemetry-demo packaging. Core value goals repivoted to container-free PVL-016 (native OTLP projection + bare-metal polyglot showcase).
<!-- SECTION:NOTES:END -->
