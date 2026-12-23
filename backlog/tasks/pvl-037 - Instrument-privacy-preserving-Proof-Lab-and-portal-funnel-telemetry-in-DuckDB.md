---
id: PVL-037
title: Instrument privacy-preserving Proof Lab and portal funnel telemetry in DuckDB
status: To Do
assignee: []
created_date: '2026-12-23T01:32:36Z'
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
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Emit sanitized zero-PII Proof Lab and documentation funnel markers via panoramic.event.v1 into DuckDB views to measure onboarding drop-offs without third-party trackers.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 DuckDB view tracks Proof Lab step completion and open drops without cookies or personal identifiers
- [ ] #2 Automated verifier confirms zero third-party tracker scripts or PII leak into static outputs
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
