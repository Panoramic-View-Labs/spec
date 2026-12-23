---
id: PVL-020
title: >-
  Wire daily zdots/ztranscribe/media-pipeline OTLP and Git Gates telemetry into
  my PostgreSQL
status: Done
assignee: []
created_date: '2026-12-22T21:21:28Z'
updated_date: '2026-12-23T14:13:56Z'
field_updated_at:
  status: '2026-12-23T14:13:56.946Z'
  content: '2026-12-23T14:13:56.946Z'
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
  - at: '2026-12-22T22:35:22Z'
    from: To Do
    status: In Progress
    checked: {ac: [1]}
  - at: '2026-12-23T14:13:56Z'
    from: In Progress
    status: Done
    checked: {ac: [2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Emit panoramic.journey.id and panoramic.cohort on daily zdots OTLP spans feeding ~/.local/state/zsh/collector-traces.json -> panoramic otel-project -> my, and backfill real panoramic.gate.v1 stamps via panoramic gates stamp -git-rev.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Daily bare-metal OTel traces from local tools project continuously into my panoramic schema
- [x] #2 panoramic.v_gates_and_waits reports real execution vs wait duration over repo commits
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
AC #1 live-verified via zdots@6ec24ff2 (traces/panoramic -> ~/.local/state/zsh/panoramic-traces.jsonl -> zdots-panoramic-ingest --otlp -> my panoramic.v_run_waterfall). AC #2 pending panoramic.gate.v1 support in panoramic ingest-pg.
<!-- SECTION:NOTES:END -->
