---
id: PVL-011
title: Migrate media-pipeline and ztranscribe onto panoramic-rb and panoramic verify
status: Done
assignee: []
created_date: '2026-12-22T17:54:35Z'
updated_date: '2026-12-22T18:44:49Z'
field_updated_at:
  status: '2026-12-22T18:44:49.297Z'
  content: '2026-12-22T18:44:49.297Z'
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
  - at: '2026-12-22T18:22:58Z'
    from: To Do
    status: In Progress
    checked: {ac: [1, 2]}
  - at: '2026-12-22T18:44:49Z'
    from: In Progress
    status: Done
    checked: {ac: [3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Swap media-pipeline internal calibration/SLO/proof/catalog verification onto panoramic_view gem and panoramic verify behind compatibility shims; share flow tracing with ztranscribe.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 mp panoramic runs/compare/calibrate/catalog behave identically over panoramic_view
- [x] #2 media-pipeline RSpec and proof verification pass without regressions
- [x] #3 ztranscribe subprocess markers join cleanly to parent media-pipeline runs
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
2026-12-22: Refactored media-pipeline PanoramicBoundaryEvent, PanoramicCalibrationService, PanoramicSloEvaluator, and bin/mp-verify-proof onto panoramic_view gem and panoramic verify z3 (20/20 RSpec, 13/13 bin/mp-lint, bin/mp-verify-proof passed). Uncommitted in media-pipeline.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Refactored media-pipeline (a95f38a + catalog pin 0b8b90a: panoramic_view gem, bin/mp-verify-proof -> panoramic verify z3; 1059/1059 RSpec, 13/13 bin/mp-lint, 36/36 typecheck) and ztranscribe (e911eb5: ztranscribe-diagrams + panoramic.* OTLP span propagation; 16/16 bats passed).
<!-- SECTION:FINAL_SUMMARY:END -->
