---
id: PVL-006
title: Build panoramic-rb gem and panoramic_view-rails adapter
status: Done
assignee: []
created_date: '2026-12-22T17:54:34Z'
updated_date: '2026-12-22T18:13:52Z'
field_updated_at:
  status: '2026-12-22T18:13:52.071Z'
  content: '2026-12-22T18:13:52.071Z'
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
  - at: '2026-12-22T18:13:52Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Extract FlowRegistry, append-only BoundaryEvent guard, cohort-isolated percentile Calibration, SloEvaluator, and SolidQueue/ActiveJob correlation propagation from media-pipeline.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Gem passes RuboCop, RBS/unit specs, and emits valid panoramic.event.v1 payloads
- [x] #2 Cohort isolation and percentile calibration match SKILL.md rules
- [x] #3 Rails adapter integrates cleanly with panoramic-pg schema
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Shipped panoramic_view gem + Rails AppendOnly guard in panoramic-rb@HEAD; rubocop (0 offenses), rspec (7/7 + live spec schema validation), and gitleaks passed.
<!-- SECTION:FINAL_SUMMARY:END -->
