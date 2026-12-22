---
id: PVL-007
title: Build panoramic-py contextvars, OTel/JSONL, and subprocess handoff package
status: To Do
assignee: []
created_date: '2026-12-22T17:54:34Z'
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
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Provide pure-Python 3.11+ contextvars run/gate context managers, optional opentelemetry-api bridge, JSONL sink, and subprocess_env() for generated Python scripts and ML/STT tools.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Sync and asyncio context propagation passes pytest suite
- [ ] #2 subprocess_env() emits TRACEPARENT and PANORAMIC_* keys matching panoramic-go
- [ ] #3 Emitted JSONL validates against panoramic.event.v1 schema
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
