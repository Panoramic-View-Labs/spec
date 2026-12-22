---
id: PVL-016
title: Native OTLP span projection and container-free polyglot showcase
status: Done
assignee: []
created_date: '2026-12-22T20:41:13Z'
updated_date: '2026-12-22T20:43:32Z'
field_updated_at:
  status: '2026-12-22T20:43:32.700Z'
  content: '2026-12-22T20:43:32.700Z'
labels:
  - wave4
  - showcase
  - otel
milestone: m-3
dependencies:
  - PVL-004
  - PVL-005
  - PVL-006
  - PVL-007
  - PVL-008
  - PVL-012
  - PVL-015
priority: high
type: feature
ordinal: 15000
workflow_history:
  - at: '2026-12-22T20:41:13Z'
    status: To Do
  - at: '2026-12-22T20:43:32Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Deliver the core OTel Showcase value goal without containers: project standard OTel Collector OTLP spans carrying panoramic.* attributes into panoramic.event.v1 / panoramic-pg, and prove W3C traceparent + cohort=control isolation across Shell, Go, TS, Python, Ruby, Z3, Jaeger v2, and PostgreSQL.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 panoramic otel-project and panoramic ingest-pg -otlp project OTLP resourceSpans JSON/JSONL into panoramic.event.v1 and PostgreSQL
- [x] #2 Runnable container-free 6-plane showcase executes Shell, Go, TS, Python, Ruby, Z3, and native OTLP -> bare-metal Jaeger/PostgreSQL
- [x] #3 panoramicviewlabs.github.io/viewer loads the polyglot + OTLP showcase evidence stream cleanly
- [x] #4 Container-dependent PVL-014 pinned with containers-pinned label and M4 roadmap updated
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Added panoramic otel-project and panoramic ingest-pg -otlp to panoramic-go; built container-free 6-plane polyglot + native OTLP showcase in examples/polyglot-journey/ verified against bare-metal otel-collector, Jaeger v2 storage logs, Z3, and PostgreSQL panoramic views; exported showcase stream into panoramicviewlabs.github.io/viewer.
<!-- SECTION:NOTES:END -->
