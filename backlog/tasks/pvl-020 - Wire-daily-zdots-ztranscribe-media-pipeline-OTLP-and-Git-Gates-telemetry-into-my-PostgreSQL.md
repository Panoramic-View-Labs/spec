---
id: PVL-020
title: >-
  Wire daily zdots/ztranscribe/media-pipeline OTLP and Git Gates telemetry into
  my PostgreSQL
status: To Do
assignee: []
created_date: '2026-12-22T21:21:28Z'
labels:
  - wave4
  - dogfooding
  - otel
milestone: m-3
dependencies:
  - PVL-015
  - PVL-016
priority: medium
type: feature
ordinal: 19000
workflow_history:
  - at: '2026-12-22T21:21:28Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Emit panoramic.journey.id and panoramic.cohort on daily zdots OTLP spans feeding ~/.local/state/zsh/collector-traces.json -> panoramic otel-project -> my, and backfill real panoramic.gate.v1 stamps via panoramic gates stamp -git-rev.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Daily bare-metal OTel traces from local tools project continuously into my panoramic schema
- [ ] #2 panoramic.v_gates_and_waits reports real execution vs wait duration over repo commits
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
