---
id: PVL-002
title: Build panoramic-go core SDK and panoramic verify CLI
status: In Progress
assignee: []
created_date: '2026-12-22T17:54:20Z'
updated_date: '2026-12-22T17:54:20Z'
field_updated_at:
  status: '2026-12-22T17:54:20.307Z'
  content: '2026-12-22T17:54:20.307Z'
labels:
  - wave1
  - foundation
  - sdk
milestone: m-0
dependencies:
  - PVL-001
priority: high
type: feature
ordinal: 2000
workflow_history:
  - at: '2026-12-22T17:54:20Z'
    status: To Do
  - at: '2026-12-22T17:54:20Z'
    from: To Do
    status: In Progress
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Implement thin Go SDK (Event, MetricLabels, Carrier, SlogHandler, FileSink/WriterSink) and panoramic CLI (emit, verify z3/diagrams/catalog, env) without heavy third-party dependencies.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 go vet and go test -race pass including live JSON Schema validation against spec
- [x] #2 panoramic verify z3 executes real z3 and emits panoramic.proof.v1 certificates
- [ ] #3 Signed initial SDK/CLI commit pushed to Panoramic-View-Labs/panoramic-go
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
2026-12-22: Built and tested (go vet, go test -race 7/7 pass, real z3 verified, gitleaks clean); 12 files staged in panoramic-go awaiting signed commit + push.
<!-- SECTION:NOTES:END -->
