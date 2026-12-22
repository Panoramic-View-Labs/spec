---
id: PVL-008
title: Add shell shim, panoramic gates CLI, and OTLP-to-PG loader in panoramic-go
status: To Do
assignee: []
created_date: '2026-12-22T17:54:34Z'
labels:
  - wave2
  - sdk
  - foundation
milestone: m-1
dependencies:
  - PVL-002
  - PVL-004
priority: high
type: feature
ordinal: 8000
workflow_history:
  - at: '2026-12-22T17:54:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Ship tiny sourced shell shim (panoramic.sh), panoramic gates collector (git/PR/CI/Backlog stamps -> panoramic.gate.v1), and OTLP/JSONL-to-PostgreSQL ingestion loader.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Shell shim wraps panoramic emit without jq/JSON string construction in Zsh/Bash
- [ ] #2 panoramic gates emits schema-valid panoramic.gate.v1 records from git and gh
- [ ] #3 Loader persists panoramic.event.v1 streams idempotently into panoramic-pg
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
