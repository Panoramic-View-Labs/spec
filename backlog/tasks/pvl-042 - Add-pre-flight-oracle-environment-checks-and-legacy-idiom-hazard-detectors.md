---
id: PVL-042
title: Add pre-flight oracle environment checks and legacy idiom hazard detectors
status: To Do
assignee: []
created_date: '2026-12-26T08:04:00Z'
updated_date: '2026-12-26T08:04:00Z'
labels:
  - wave9
  - runner
  - reliability
dependencies:
  - PVL-040
priority: medium
ordinal: 118000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Encode lessons from `just3ws/ccs` runtime crashes into deterministic pre-flight and static checks: Colima/Lima disk collisions, disk headroom, host DB port bindings (`:5432`), chained bang mutators returning `nil` (`.flatten!.compact!`), partial nil-user view guards, no-op `before_save` callbacks, and leftover debugger / `raise TODO` statements.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Pre-flight runner diagnoses port and VM collisions cleanly before launching legacy oracle containers
- [ ] #2 Deterministic hazard checks flag chained bang mutators, partial nil guards, and leftover debuggers in repo validation
<!-- AC:END -->
