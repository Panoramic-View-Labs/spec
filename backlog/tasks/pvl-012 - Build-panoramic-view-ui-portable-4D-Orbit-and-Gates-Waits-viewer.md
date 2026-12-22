---
id: PVL-012
title: Build @panoramicviewlabs/ui portable 4D Orbit and Gates & Waits viewer
status: Done
assignee: []
created_date: '2026-12-22T17:54:35Z'
updated_date: '2026-12-22T18:44:49Z'
field_updated_at:
  status: '2026-12-22T18:44:49.363Z'
  content: '2026-12-22T18:44:49.363Z'
labels:
  - wave3
  - sdk
milestone: m-2
dependencies:
  - PVL-001
  - PVL-005
priority: medium
type: feature
ordinal: 12000
workflow_history:
  - at: '2026-12-22T17:54:35Z'
    status: To Do
  - at: '2026-12-22T18:44:49Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Consolidate panoramic-live-ui.html, /panoramic/orbit, and waterfall rendering into one static bundle consuming panoramic.event.v1, panoramic.catalog.v1, and panoramic.gate.v1.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Static UI renders journey timelines, 4D topology, and Gates & Waits waterfalls from JSONL/catalog fixtures
- [x] #2 Embeddable in Rails, zdots-statusd, and static GitHub Pages
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Shipped @panoramicviewlabs/core/ui projections and static HTML viewer in panoramic-ts@b853195; 5/5 node --test specs and gitleaks passed.
<!-- SECTION:FINAL_SUMMARY:END -->
