---
id: PVL-007
title: Build panoramic-py contextvars, OTel/JSONL, and subprocess handoff package
status: Done
assignee: []
created_date: '2026-12-22T17:54:34Z'
updated_date: '2026-12-22T18:13:52Z'
field_updated_at:
  status: '2026-12-22T18:13:52.193Z'
  content: '2026-12-22T18:13:52.193Z'
labels:
  - wave2
  - sdk
milestone: m-1
dependencies:
  - PVL-001
priority: high
type: feature
ordinal: 7000
workflow_history:
  - at: '2026-12-22T17:54:34Z'
    status: To Do
  - at: '2026-12-22T18:13:52Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Provide pure-Python 3.11+ contextvars run/gate context managers, optional opentelemetry-api bridge, JSONL sink, and subprocess_env() for generated Python scripts and ML/STT tools.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Sync and asyncio context propagation passes pytest suite
- [x] #2 subprocess_env() emits TRACEPARENT and PANORAMIC_* keys matching panoramic-go
- [x] #3 Emitted JSONL validates against panoramic.event.v1 schema
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Shipped panoramic-view Python package (contextvars, gate, subprocess_env, JsonlSink, OTel bridge) in panoramic-py@HEAD; unittest (3/3 + live spec schema validation) and gitleaks passed.
<!-- SECTION:FINAL_SUMMARY:END -->
