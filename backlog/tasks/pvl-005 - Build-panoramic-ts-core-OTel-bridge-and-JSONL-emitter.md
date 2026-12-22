---
id: PVL-005
title: Build panoramic-ts core, OTel bridge, and JSONL emitter
status: Done
assignee: []
created_date: '2026-12-22T17:54:34Z'
updated_date: '2026-12-22T18:13:51Z'
field_updated_at:
  status: '2026-12-22T18:13:51.948Z'
  content: '2026-12-22T18:13:51.948Z'
labels:
  - wave2
  - sdk
milestone: m-1
dependencies:
  - PVL-001
priority: high
type: feature
ordinal: 5000
workflow_history:
  - at: '2026-12-22T17:54:34Z'
    status: To Do
  - at: '2026-12-22T18:13:51Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Extract core TS/Node emitter from Phalanx Duel: @panoramicviewlabs/core (generated semconv + typed boundaries), @panoramicviewlabs/otel, @panoramicviewlabs/jsonl, and HTTP/WS context propagation.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 TypeScript packages emit valid panoramic.event.v1 JSONL validated against spec
- [x] #2 High-cardinality identity attributes blocked from OTel metric labels
- [x] #3 Unit tests and typecheck pass in CI
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Shipped @panoramicviewlabs/core (event, otel, jsonl, propagation, pair) in panoramic-ts@HEAD; 3/3 node --test specs + live spec schema validation + gitleaks passed.
<!-- SECTION:FINAL_SUMMARY:END -->
