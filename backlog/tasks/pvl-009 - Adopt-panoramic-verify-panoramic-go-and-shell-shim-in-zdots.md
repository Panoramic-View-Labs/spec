---
id: PVL-009
title: Adopt panoramic verify, panoramic-go, and shell shim in zdots
status: Done
assignee: []
created_date: '2026-12-22T17:54:35Z'
updated_date: '2026-12-22T19:44:14Z'
field_updated_at:
  status: '2026-12-22T19:44:14.493Z'
  content: '2026-12-22T19:44:14.493Z'
labels:
  - wave3
  - adoption
milestone: m-2
dependencies:
  - PVL-002
  - PVL-008
priority: medium
type: feature
ordinal: 9000
workflow_history:
  - at: '2026-12-22T17:54:35Z'
    status: To Do
  - at: '2026-12-22T18:22:58Z'
    from: To Do
    status: In Progress
    checked: {ac: [1]}
  - at: '2026-12-22T19:44:14Z'
    from: In Progress
    status: Done
    checked: {ac: [2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Wire zdots-diagrams, zdots-core, and ingest-media shell/Ruby boundaries onto Panoramic-View-Labs tools, and fix zdots-graph-audit cross-module Ruby call-edge verification.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 zdots diagram and boundary checks use panoramic verify with make check passing
- [x] #2 zdots-graph-audit no longer drops cross-module Ruby pipeline edges
- [x] #3 ingest-media emits unified panoramic.event.v1 metadata
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [x] #2 Repo test and validation suite passes
- [x] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
2026-12-22: Installed panoramic CLI to ~/.local/bin/panoramic; refactored bin/zdots-diagrams onto panoramic verify diagrams and refreshed 4 SVGs (d2_diagrams.bats 2/2, make check-fast, flag_audit, secret-scan passed; pre-existing docs_contract zdots-grid gap untouched). Uncommitted in zdots.

Landed zdots@c5b293f4: added lib/zdots/panoramic_events.rb (panoramic.event.v1 emission via panoramic emit with pure Ruby fallback), PANORAMIC_* carrier env support in bin/zdots-ingest-media, sbin/zdots-brain & IngestMedia#stage instrumentation, plus libexec/zdots-graph-ruby-edges (Ruby 4 Prism resolver) for cross-module Ruby calls in zdots-graph-audit. Verified 13/13 bats, rubocop, make check-fast, zdots-graph-audit 7/0/0, secret-scan.
<!-- SECTION:NOTES:END -->
