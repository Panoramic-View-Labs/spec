---
id: PVL-022
title: 'Scaffold Season 1 Video Series: Communicating Intent Through Blinkenlights'
status: Done
assignee: []
created_date: '2026-12-22T21:26:18Z'
updated_date: '2026-12-22T21:26:18Z'
field_updated_at:
  status: '2026-12-22T21:26:18.774Z'
  content: '2026-12-22T21:26:18.774Z'
labels:
  - wave4
  - education
  - media
milestone: m-3
dependencies:
  - PVL-017
  - PVL-018
priority: medium
type: feature
ordinal: 21000
workflow_history:
  - at: '2026-12-22T21:26:18Z'
    status: To Do
  - at: '2026-12-22T21:26:18Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Create declarative Season 1 curriculum manifest and /series/ page on panoramicviewlabs.github.io pairing 16:9 runnable demos + 9:16 cuts grounded in live terminal/Jaeger/Postgres/viewer telemetry (Communicating Intent Through Blinkenlights).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 panoramicviewlabs.github.io/_data/curriculum.yml defines Season 1 (8 episodes) with runnable_cmd, intent_signal, beats, companion_url, and youtube_id slots
- [x] #2 panoramicviewlabs.github.io/series/ renders Season 1 cleanly in Jekyll nav and verify_site.py
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Created Season 1 curriculum manifest (_data/curriculum.yml) and /series/ page ('Communicating Intent Through Blinkenlights') on panoramicviewlabs.github.io with 8 runnable episodes and youtube-nocookie auto-embed readiness.
<!-- SECTION:NOTES:END -->
