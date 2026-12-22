---
id: PVL-002
title: Build panoramic-go core SDK and panoramic verify CLI
status: Done
assignee: []
created_date: '2026-12-22T17:54:20Z'
updated_date: '2026-12-22T18:00:26Z'
field_updated_at:
  status: '2026-12-22T18:00:26.626Z'
  content: '2026-12-22T18:00:26.626Z'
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
  - at: '2026-12-22T18:00:26Z'
    from: In Progress
    status: Done
    checked: {ac: [3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Implement thin Go SDK (Event, MetricLabels, Carrier, SlogHandler, FileSink/WriterSink) and panoramic CLI (emit, verify z3/diagrams/catalog, env) without heavy third-party dependencies.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 go vet and go test -race pass including live JSON Schema validation against spec
- [x] #2 panoramic verify z3 executes real z3 and emits panoramic.proof.v1 certificates
- [x] #3 Signed initial SDK/CLI commit pushed to Panoramic-View-Labs/panoramic-go
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
2026-12-22: Built and tested (go vet, go test -race 7/7 pass, real z3 verified, gitleaks clean); 12 files staged in panoramic-go awaiting signed commit + push.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Shipped panoramic-go SDK and panoramic CLI (emit, verify z3/diagrams/catalog, env) in panoramic-go@0b8914e; go vet, go test -race (7/7), live spec schema check, real z3 verification, and gitleaks passed.
<!-- SECTION:FINAL_SUMMARY:END -->
