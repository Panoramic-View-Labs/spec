---
id: PVL-011
title: Migrate media-pipeline and ztranscribe onto panoramic-rb and panoramic verify
status: To Do
assignee: []
created_date: '2026-12-22T17:54:35Z'
labels:
  - wave3
  - adoption
milestone: m-2
dependencies:
  - PVL-002
  - PVL-006
priority: medium
type: feature
ordinal: 11000
workflow_history:
  - at: '2026-12-22T17:54:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Swap media-pipeline internal calibration/SLO/proof/catalog verification onto panoramic_view gem and panoramic verify behind compatibility shims; share flow tracing with ztranscribe.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 mp panoramic runs/compare/calibrate/catalog behave identically over panoramic_view
- [ ] #2 media-pipeline RSpec and proof verification pass without regressions
- [ ] #3 ztranscribe subprocess markers join cleanly to parent media-pipeline runs
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
