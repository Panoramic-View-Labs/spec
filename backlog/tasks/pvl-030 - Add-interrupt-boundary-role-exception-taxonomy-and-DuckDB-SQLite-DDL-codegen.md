---
id: PVL-030
title: Add interrupt boundary role, exception taxonomy, and DuckDB/SQLite DDL codegen
status: Done
assignee: []
created_date: '2026-12-22T22:59:36Z'
updated_date: '2026-12-22T23:07:26Z'
field_updated_at:
  status: '2026-12-22T23:07:26.901Z'
  content: '2026-12-22T23:07:26.901Z'
labels:
  - wave7
  - contracts
dependencies:
  - PVL-023
priority: high
ordinal: 106000
workflow_history:
  - at: '2026-12-22T22:59:36Z'
    status: In Progress
  - at: '2026-12-22T23:07:26Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Distinguish expected interrupts and unexpected exceptions from domain errors across semconv, JSON Schema, SQLite/DuckDB DDL codegen, and PostgreSQL v_boundary_pairs.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 semconv/panoramic.yaml and panoramic.event.v1 include interrupt boundary role, interrupt.kind, and exception taxonomy
- [x] #2 scripts/generate.py emits strongly typed DuckDB and SQLite DDL + views matching panoramic-pg
- [x] #3 panoramic-pg and zdots SQL schema close boundary pairs on interrupt as well as egress/error
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
