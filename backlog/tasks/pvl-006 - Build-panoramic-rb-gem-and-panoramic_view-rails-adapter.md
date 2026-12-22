---
id: PVL-006
title: Build panoramic-rb gem and panoramic_view-rails adapter
status: To Do
assignee: []
created_date: '2026-12-22T17:54:34Z'
labels:
  - wave2
  - sdk
milestone: m-1
dependencies:
  - PVL-001
  - PVL-004
priority: high
type: feature
ordinal: 6000
workflow_history:
  - at: '2026-12-22T17:54:34Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Extract FlowRegistry, append-only BoundaryEvent guard, cohort-isolated percentile Calibration, SloEvaluator, and SolidQueue/ActiveJob correlation propagation from media-pipeline.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Gem passes RuboCop, RBS/unit specs, and emits valid panoramic.event.v1 payloads
- [ ] #2 Cohort isolation and percentile calibration match SKILL.md rules
- [ ] #3 Rails adapter integrates cleanly with panoramic-pg schema
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
