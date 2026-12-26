---
id: PVL-043
title: Add dual-cohort control vs operational parity mode to panoramic diff
status: In Progress
assignee: []
created_date: '2026-12-26T08:04:00Z'
updated_date: '2026-12-26T08:12:00Z'
labels:
  - wave9
  - runner
  - dfgdiff
dependencies:
  - PVL-039
  - PVL-041
  - PVL-042
priority: medium
ordinal: 119000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Compare `cohort=control` spec execution streams (e.g. `ActiveSupport::Notifications` probes inside `ccs-2025-12` RSpec/Cucumber) directly against `cohort=operational` request logs in `panoramic diff`, reporting untested live paths vs dead unexercised code.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 `panoramic diff -compare control:operational` highlights live paths with zero spec coverage separately from unexercised catalog nodes
- [ ] #2 Verified on live `ccs-2025-12` spec + HTTP runs once Colima / Postgres port override is active
<!-- AC:END -->
