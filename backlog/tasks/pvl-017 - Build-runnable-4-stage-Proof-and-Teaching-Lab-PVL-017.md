---
id: PVL-017
title: Build runnable 4-stage Proof and Teaching Lab (PVL-017)
status: Done
assignee: []
created_date: '2026-12-22T20:47:55Z'
updated_date: '2026-12-22T20:48:36Z'
field_updated_at:
  status: '2026-12-22T20:48:36.448Z'
  content: '2026-12-22T20:48:36.448Z'
labels:
  - wave4
  - education
  - otel
milestone: m-3
dependencies:
  - PVL-016
priority: high
type: feature
ordinal: 16000
workflow_history:
  - at: '2026-12-22T20:47:55Z'
    status: To Do
  - at: '2026-12-22T20:48:36Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Turn the 4 observability proof assertions into an ordered, runnable bare-metal lab (make proof-lab): (1) timed first-trace control drill, (2) silent-drop open-boundary fault drill + closure, (3) zero-SDK stock OTLP span joining the polyglot journey, (4) schema/PG/gate receipt exported to the portal viewer.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 examples/proof-lab/run.sh executes all 4 proof stages in sequence with fail-closed Z3, schema, and SQL assertions
- [x] #2 Stage 3 proves vanilla OTLP JSON without importing any panoramic-* SDK joins panoramic.v_run_waterfall cleanly
- [x] #3 panoramicviewlabs.github.io/experiments and /viewer publish the 4-stage lab and sample evidence bundle
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Implemented 4-stage sequential Proof & Teaching Lab (make proof-lab) with timed control onboarding, Z3/SQL open-seam fault drill, pure stdlib zero-SDK OTLP span projection into v_run_waterfall, Draft 2020-12 JSON Schema verification, and viewer bundle published on panoramicviewlabs.github.io.
<!-- SECTION:NOTES:END -->
