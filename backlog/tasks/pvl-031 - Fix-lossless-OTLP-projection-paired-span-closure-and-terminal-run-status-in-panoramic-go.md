---
id: PVL-031
title: >-
  Fix lossless OTLP projection, paired span closure, and terminal run status in
  panoramic-go
status: Done
assignee: []
created_date: '2026-12-22T22:59:36Z'
updated_date: '2026-12-22T23:11:23Z'
field_updated_at:
  status: '2026-12-22T23:11:23.878Z'
  content: '2026-12-22T23:11:23.878Z'
labels:
  - wave7
  - go-sdk
dependencies:
  - PVL-030
priority: high
ordinal: 107000
workflow_history:
  - at: '2026-12-22T22:59:36Z'
    status: To Do
  - at: '2026-12-22T23:07:26Z'
    from: To Do
    status: In Progress
  - at: '2026-12-22T23:11:23Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Prevent silent drops of captured error/HTTP ingress spans without panoramic.journey.id, optionally pair completed single OTLP spans into ingress + closing egress/error/interrupt events, and close panoramic.runs terminal state in pgingest.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 otlpproject handles interrupt/exception semantics and derives surface/URI instead of unknown://
- [x] #2 otlpproject retains captured error/boundary spans with bounded synthetic journey fallback when panoramic.journey.id is omitted
- [x] #3 pgingest updates terminal panoramic.runs status/completed_at/path_duration_ms on egress/error/interrupt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
