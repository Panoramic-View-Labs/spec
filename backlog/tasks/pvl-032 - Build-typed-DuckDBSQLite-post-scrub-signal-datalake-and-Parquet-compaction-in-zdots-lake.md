---
id: PVL-032
title: >-
  Build typed DuckDB+SQLite post-scrub signal datalake and Parquet compaction in
  zdots-lake
status: Done
assignee: []
created_date: '2026-12-22T22:59:36Z'
updated_date: '2026-12-22T23:18:39Z'
field_updated_at:
  status: '2026-12-22T23:18:39.414Z'
  content: '2026-12-22T23:18:39.414Z'
labels:
  - wave7
  - datalake
dependencies:
  - PVL-030
  - PVL-031
priority: high
ordinal: 108000
workflow_history:
  - at: '2026-12-22T22:59:36Z'
    status: To Do
  - at: '2026-12-22T23:11:23Z'
    from: To Do
    status: In Progress
  - at: '2026-12-22T23:18:39Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Turn zdots-lake into a strongly typed post-scrub signal datalake attaching history.sqlite3, PostgreSQL my, and Hive-partitioned Parquet compacted before collector rotation evicts events.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 zdots-lake compact allowlists post-scrub telemetry only and denies unscrubbed collector-diag.jsonl
- [x] #2 Partitioned Parquet + datalake.duckdb materialize typed observations, boundary_events, and SQL anomaly rollups at zero LLM tokens
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
