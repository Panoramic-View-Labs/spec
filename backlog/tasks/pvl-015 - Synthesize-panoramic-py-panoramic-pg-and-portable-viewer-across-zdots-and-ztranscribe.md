---
id: PVL-015
title: >-
  Synthesize panoramic-py, panoramic-pg, and portable viewer across zdots and
  ztranscribe
status: Done
assignee: []
created_date: '2026-12-22T20:29:42Z'
updated_date: '2026-12-22T20:33:00Z'
field_updated_at:
  status: '2026-12-22T20:33:00.319Z'
  content: '2026-12-22T20:33:00.319Z'
labels:
  - wave4
  - adoption
dependencies:
  - PVL-009
priority: medium
type: feature
ordinal: 15000
workflow_history:
  - at: '2026-12-22T20:29:42Z'
    status: To Do
  - at: '2026-12-22T20:33:00Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Close out real-system Panoramic View Labs adoption gaps across zdots and ztranscribe before PVL-014.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Install panoramic-pg schema and views into zdots my PostgreSQL database via Sequel migration
- [x] #2 Add zdots-panoramic-ingest CLI with manpage, docs_contract coverage, and live Postgres ingestion test
- [x] #3 Wire panoramic-py into zdots-gh report generation and ztranscribe diarize with mypy strict passing
- [x] #4 Add portable viewer subcommand to zdots-grid opening @panoramicviewlabs/core/ui
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Wired panoramic-pg into zdots PostgreSQL DB my via Sequel migration + zdots-panoramic-ingest; wired panoramic-py into zdots-gh report.py and ztranscribe bin/diarize; added portable viewer subcommand to zdots-grid.
<!-- SECTION:NOTES:END -->
