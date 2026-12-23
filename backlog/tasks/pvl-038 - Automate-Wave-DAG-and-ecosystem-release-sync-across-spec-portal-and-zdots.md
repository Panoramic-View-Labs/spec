---
id: PVL-038
title: Automate Wave DAG and ecosystem release sync across spec, portal, and zdots
status: Done
assignee: []
created_date: '2026-12-23T01:32:36Z'
updated_date: '2026-12-23T02:55:20Z'
field_updated_at:
  status: '2026-12-23T02:55:20.318Z'
  content: '2026-12-23T02:55:20.318Z'
labels:
  - wave8
  - automation
  - governance
dependencies:
  - PVL-034
  - PVL-036
  - PVL-037
priority: high
ordinal: 114000
workflow_history:
  - at: '2026-12-23T01:32:36Z'
    status: To Do
  - at: '2026-12-23T02:54:35Z'
    from: To Do
    status: In Progress
  - at: '2026-12-23T02:55:20Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Wire sync_from_spec.py and Groma/Graphify exports so roadmap-dag.svg, package compatibility matrices, and media ingest publish hooks stay synchronized across releases.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 make validate and sync_from_spec.py verify roadmap DAG, repo links, and schema artifacts in CI
- [x] #2 Release gate verifies end-to-end ingest and publish pair closure before updating portal artifacts
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
