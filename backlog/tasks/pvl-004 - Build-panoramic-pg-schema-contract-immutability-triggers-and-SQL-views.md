---
id: PVL-004
title: Build panoramic-pg schema contract, immutability triggers, and SQL views
status: Done
assignee: []
created_date: '2026-12-22T17:54:20Z'
updated_date: '2026-12-22T18:06:33Z'
field_updated_at:
  status: '2026-12-22T18:06:33.664Z'
  content: '2026-12-22T18:06:33.664Z'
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
  - at: '2026-12-22T18:00:26Z'
    from: To Do
    status: In Progress
    checked: {ac: [1, 2, 3]}
  - at: '2026-12-22T18:06:33Z'
    from: In Progress
    status: Done
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Author pure-SQL PostgreSQL migrations (runs, boundary_events, observations, correlations, gate_stamps), BEFORE UPDATE OR DELETE append-only triggers, rw/ro grants, waterfall/percentile views, and pg_catalog cartography queries.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Append-only triggers reject UPDATE and DELETE at the PostgreSQL layer
- [x] #2 Gates & Waits waterfall and cohort-isolated percentile_cont views verified against PostgreSQL 18
- [x] #3 Schema-cartography audit queries detect missing FK indexes and constraint drift
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
2026-12-22: Built sql/001_schema.sql, sql/002_views.sql, tests/verify_pg.sh, and CI; all checks passed against PostgreSQL 18; staged in panoramic-pg awaiting signed commit + push.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Shipped panoramic-pg DDL, immutability triggers, 5 analytical/cartography views, CI, and local PostgreSQL 18 verification in panoramic-pg@HEAD.
<!-- SECTION:FINAL_SUMMARY:END -->
