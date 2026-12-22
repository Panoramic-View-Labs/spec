---
id: PVL-014
title: Build panoramicviewlabs/otel-demo overlay on OpenTelemetry Astronomy Shop
status: To Do
assignee: []
created_date: '2026-12-22T17:54:36Z'
updated_date: '2026-12-22T20:29:54Z'
field_updated_at:
  content: '2026-12-22T20:29:54.905Z'
labels:
  - wave4
  - showcase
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
ordinal: 14000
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
