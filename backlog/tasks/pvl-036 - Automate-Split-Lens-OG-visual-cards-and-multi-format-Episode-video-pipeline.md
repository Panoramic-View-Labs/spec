---
id: PVL-036
title: Automate Split-Lens OG visual cards and multi-format Episode video pipeline
status: Done
assignee: []
created_date: '2026-12-23T01:32:36Z'
updated_date: '2026-12-23T02:53:09Z'
field_updated_at:
  status: '2026-12-23T02:53:09.290Z'
  content: '2026-12-23T02:53:09.290Z'
labels:
  - wave8
  - video
  - marketing
dependencies:
  - PVL-022
  - PVL-035
priority: medium
ordinal: 112000
workflow_history:
  - at: '2026-12-23T01:32:36Z'
    status: To Do
  - at: '2026-12-23T02:51:34Z'
    from: To Do
    status: In Progress
  - at: '2026-12-23T02:53:09Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Extend portal media scripts to generate deterministic Split-Lens OG cards and render Season 1 16:9 and 9:16 walkthrough cuts backed by live Proof Lab telemetry.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Deterministic generator produces 1200x630 Split-Lens OG preview assets for core landing pages
- [x] #2 Episode 1-8 video renders produce 16:9 web cuts and 9:16 short cuts linked in curriculum metadata and sitemap
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
