---
id: PVL-037
title: Instrument privacy-preserving Proof Lab and portal funnel telemetry in DuckDB
status: Done
assignee: []
created_date: '2026-12-23T01:32:36Z'
updated_date: '2026-12-23T02:54:35Z'
field_updated_at:
  status: '2026-12-23T02:54:35.231Z'
  content: '2026-12-23T02:54:35.231Z'
labels:
  - wave8
  - telemetry
  - datalake
dependencies:
  - PVL-032
  - PVL-035
priority: medium
ordinal: 113000
workflow_history:
  - at: '2026-12-23T01:32:36Z'
    status: To Do
  - at: '2026-12-23T02:53:09Z'
    from: To Do
    status: In Progress
  - at: '2026-12-23T02:54:35Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Emit sanitized zero-PII Proof Lab and documentation funnel markers via panoramic.event.v1 into DuckDB views to measure onboarding drop-offs without third-party trackers.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 DuckDB view tracks Proof Lab step completion and open drops without cookies or personal identifiers
- [x] #2 Automated verifier confirms zero third-party tracker scripts or PII leak into static outputs
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
