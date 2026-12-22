---
id: PVL-013
title: Launch panoramic-view-labs.github.io portal and canonical agent skills
status: Done
assignee: []
created_date: '2026-12-22T17:54:35Z'
updated_date: '2026-12-22T19:50:04Z'
field_updated_at:
  status: '2026-12-22T19:50:04.553Z'
  content: '2026-12-22T19:50:04.553Z'
labels:
  - wave4
  - showcase
milestone: m-3
dependencies:
  - PVL-003
  - PVL-012
priority: medium
type: docs
ordinal: 13000
workflow_history:
  - at: '2026-12-22T17:54:35Z'
    status: To Do
  - at: '2026-12-22T19:50:04Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Publish generated semconv docs, Gates & Waits field guide, embedded panoramic-ui live demo, and canonical panoramic-view / system-cartography skills synced to downstream repos.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Portal builds cleanly with live semconv docs and interactive viewer
- [x] #2 Canonical skills in spec stay synced with zdots and consumer repos
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [x] #2 Repo test and validation suite passes
- [x] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Built panoramic-view-labs.github.io with synthesized field experiments from just3ws.github.io and phalanxduel.github.io, live generated semconv & schemas, Gates & Waits guide, and embedded @panoramic-view/core/ui browser viewer; added canonical skills & verify_skills.py parity gate in spec.
<!-- SECTION:NOTES:END -->
