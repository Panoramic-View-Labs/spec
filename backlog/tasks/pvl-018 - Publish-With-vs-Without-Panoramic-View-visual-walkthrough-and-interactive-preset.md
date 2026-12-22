---
id: PVL-018
title: >-
  Publish With vs Without Panoramic View visual walkthrough and interactive
  preset
status: Done
assignee: []
created_date: '2026-12-22T21:21:28Z'
updated_date: '2026-12-22T21:22:33Z'
field_updated_at:
  status: '2026-12-22T21:22:33.094Z'
  content: '2026-12-22T21:22:33.094Z'
labels:
  - wave4
  - education
  - docs
milestone: m-3
dependencies:
  - PVL-017
priority: high
type: docs
ordinal: 17000
workflow_history:
  - at: '2026-12-22T21:21:28Z'
    status: To Do
  - at: '2026-12-22T21:22:33Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Clarify why Panoramic View concepts matter beyond stock OTel alone: side-by-side comparison of silent drops, cohort latency poisoning, and proof gates on /with-vs-without/ plus ?preset=comparison deep-link into /viewer/.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Compiled D2 comparison diagram synced to portal
- [x] #2 /with-vs-without/ page published and wired into navigation and verify_site.py
- [x] #3 Schema-valid comparison JSONL dataset loadable via /viewer/?preset=comparison
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Published /with-vs-without/ page, compiled with-vs-without.svg D2 comparison diagram, and schema-validated with-vs-without.jsonl comparison preset loadable via /viewer/?preset=comparison.
<!-- SECTION:NOTES:END -->
