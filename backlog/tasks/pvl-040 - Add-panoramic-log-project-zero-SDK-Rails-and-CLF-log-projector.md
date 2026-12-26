---
id: PVL-040
title: Add panoramic log-project zero-SDK Rails and CLF log projector
status: Done
assignee: []
created_date: '2026-12-26T08:04:00Z'
updated_date: '2026-12-26T08:04:00Z'
labels:
  - wave9
  - runner
  - archaeology
dependencies:
  - PVL-039
priority: high
ordinal: 116000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Build `pkg/panoramic/logproject` and `panoramic log-project -profile rails|clf` to project legacy Rails and HTTP access logs into Draft 2020-12 `panoramic.event.v1` JSONL streams with paired ingress/egress boundaries, feature-flag gates, and rescue stacktrace `code_location`.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 `go test -count=1 ./...` passes Rails and CLF unit tests in `pkg/panoramic/logproject`
- [x] #2 Re-projecting `ccs-2025-12/log/development.log` emits 212 schema-valid `panoramic.event.v1` events matching `just3ws/ccs` catalog cleanly
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [x] #2 Repo test and validation suite passes (`go test -count=1 ./...`)
- [x] #3 All related changes committed with signature
<!-- DOD:END -->
