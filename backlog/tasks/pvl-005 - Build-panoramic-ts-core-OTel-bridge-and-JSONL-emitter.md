---
id: PVL-005
title: Build panoramic-ts core, OTel bridge, and JSONL emitter
status: To Do
assignee: []
created_date: '2026-12-22T17:54:34Z'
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
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Extract core TS/Node emitter from Phalanx Duel: @panoramic-view/core (generated semconv + typed boundaries), @panoramic-view/otel, @panoramic-view/jsonl, and HTTP/WS context propagation.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 TypeScript packages emit valid panoramic.event.v1 JSONL validated against spec
- [ ] #2 High-cardinality identity attributes blocked from OTel metric labels
- [ ] #3 Unit tests and typecheck pass in CI
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
