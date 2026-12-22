---
id: PVL-008
title: Add shell shim, panoramic gates CLI, and OTLP-to-PG loader in panoramic-go
status: Done
assignee: []
created_date: '2026-12-22T17:54:34Z'
updated_date: '2026-12-22T18:13:52Z'
field_updated_at:
  status: '2026-12-22T18:13:52.316Z'
  content: '2026-12-22T18:13:52.316Z'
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
  - at: '2026-12-22T18:13:52Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Ship tiny sourced shell shim (panoramic.sh), panoramic gates collector (git/PR/CI/Backlog stamps -> panoramic.gate.v1), and OTLP/JSONL-to-PostgreSQL ingestion loader.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Shell shim wraps panoramic emit without jq/JSON string construction in Zsh/Bash
- [x] #2 panoramic gates emits schema-valid panoramic.gate.v1 records from git and gh
- [x] #3 Loader persists panoramic.event.v1 streams idempotently into panoramic-pg
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Shipped shell/panoramic.sh, pkg/panoramic/gates, and pkg/panoramic/pgingest in panoramic-go@HEAD; go vet, go test -race, and polyglot Go+TS+Ruby+Python->PostgreSQL 18 E2E passed.
<!-- SECTION:FINAL_SUMMARY:END -->
