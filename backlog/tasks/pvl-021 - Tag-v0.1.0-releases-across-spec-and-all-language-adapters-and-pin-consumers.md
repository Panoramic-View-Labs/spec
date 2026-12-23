---
id: PVL-021
title: Tag v0.1.0 releases across spec and all language adapters and pin consumers
status: Done
assignee: []
created_date: '2026-12-22T21:21:28Z'
updated_date: '2026-12-23T14:13:57Z'
field_updated_at:
  status: '2026-12-23T14:13:57.162Z'
  content: '2026-12-23T14:13:57.162Z'
labels:
  - wave4
  - release
milestone: m-3
dependencies:
  - PVL-016
  - PVL-017
priority: medium
type: chore
ordinal: 20000
workflow_history:
  - at: '2026-12-22T21:21:28Z'
    status: To Do
  - at: '2026-12-23T14:13:57Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Verify all test/validation suites across spec, panoramic-go, panoramic-ts, panoramic-rb, panoramic-py, and panoramic-pg; cut signed v0.1.0 tags; pin consumer install refs (zdots-gh, ztranscribe, media-pipeline, phalanxduel) to v0.1.0.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 All 6 core PVL repos verified cleanly and tagged v0.1.0 with signatures
- [x] #2 Downstream consumers pinned to v0.1.0 instead of untagged main
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
