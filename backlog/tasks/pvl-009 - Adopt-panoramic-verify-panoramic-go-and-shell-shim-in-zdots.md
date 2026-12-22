---
id: PVL-009
title: Adopt panoramic verify, panoramic-go, and shell shim in zdots
status: To Do
assignee: []
created_date: '2026-12-22T17:54:35Z'
labels:
  - wave3
  - adoption
milestone: m-2
dependencies:
  - PVL-002
  - PVL-008
priority: medium
type: feature
ordinal: 9000
workflow_history:
  - at: '2026-12-22T17:54:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Wire zdots-diagrams, zdots-core, and ingest-media shell/Ruby boundaries onto Panoramic-View-Labs tools, and fix zdots-graph-audit cross-module Ruby call-edge verification.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 zdots diagram and boundary checks use panoramic verify with make check passing
- [ ] #2 zdots-graph-audit no longer drops cross-module Ruby pipeline edges
- [ ] #3 ingest-media emits unified panoramic.event.v1 metadata
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
