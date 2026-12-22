---
id: PVL-034
title: Join static Groma+Graphify seams with runtime DuckDB signals for drift diff
status: Done
assignee: []
created_date: '2026-12-22T22:59:36Z'
updated_date: '2026-12-22T23:18:39Z'
field_updated_at:
  status: '2026-12-22T23:18:39.551Z'
  content: '2026-12-22T23:18:39.551Z'
labels:
  - wave7
  - sensemaking
dependencies:
  - PVL-032
  - PVL-026
priority: medium
ordinal: 110000
workflow_history:
  - at: '2026-12-22T22:59:36Z'
    status: To Do
  - at: '2026-12-22T23:18:39Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Load declared_seams from catalog.v1/Groma/Graphify into DuckDB and FULL OUTER JOIN against observed runtime boundaries to feed panoramic diff (PVL-027) and Wave 6 dogfooding (PVL-028).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 DuckDB conformance view exposes uninstrumented declared seams, shadow egresses, and unpaired interrupts/errors
- [x] #2 Verified end-to-end against zdots and media-pipeline telemetry
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
