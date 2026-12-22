---
id: PVL-012
title: Build @panoramic-view/ui portable 4D Orbit and Gates & Waits viewer
status: To Do
assignee: []
created_date: '2026-12-22T17:54:35Z'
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
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Consolidate panoramic-live-ui.html, /panoramic/orbit, and waterfall rendering into one static bundle consuming panoramic.event.v1, panoramic.catalog.v1, and panoramic.gate.v1.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Static UI renders journey timelines, 4D topology, and Gates & Waits waterfalls from JSONL/catalog fixtures
- [ ] #2 Embeddable in Rails, zdots-statusd, and static GitHub Pages
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
