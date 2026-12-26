---
id: PVL-039
title: Enrich panoramic diff with FaultHotspots and code_location attribution
status: Done
assignee: []
created_date: '2026-12-26T08:04:00Z'
updated_date: '2026-12-26T08:04:00Z'
labels:
  - wave9
  - runner
  - dfgdiff
dependencies:
  - PVL-027
  - PVL-030
priority: high
ordinal: 115000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Aggregate `code_location` (`filepath`, `lineno`) and `exception.type` across observed error/interrupt events in `panoramic diff`, emitting sorted `fault_hotspots` in JSON/human output and hotspot-specific `fix_hint` lines.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 `dfgdiff.Report` includes `fault_hotspots` and unit test coverage in `pkg/panoramic/dfgdiff/diff_test.go`
- [x] #2 `panoramic diff` surfaces pinned `code_location` hotspots on `just3ws/ccs` oracle baseline (`printable.html.haml:1`, `submissions/index.html.haml:5`)
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [x] #2 Repo test and validation suite passes (`go test -count=1 ./...`)
- [x] #3 All related changes committed with signature
<!-- DOD:END -->
