---
id: PVL-004
title: Build panoramic-pg schema contract, immutability triggers, and SQL views
status: To Do
assignee: []
created_date: '2026-12-22T17:54:20Z'
labels:
  - wave1
  - foundation
milestone: m-0
dependencies:
  - PVL-001
priority: high
type: feature
ordinal: 4000
workflow_history:
  - at: '2026-12-22T17:54:20Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Author pure-SQL PostgreSQL migrations (runs, boundary_events, observations, correlations, gate_stamps), BEFORE UPDATE OR DELETE append-only triggers, rw/ro grants, waterfall/percentile views, and pg_catalog cartography queries.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Append-only triggers reject UPDATE and DELETE at the PostgreSQL layer
- [ ] #2 Gates & Waits waterfall and cohort-isolated percentile_cont views verified against PostgreSQL 18
- [ ] #3 Schema-cartography audit queries detect missing FK indexes and constraint drift
<!-- AC:END -->
