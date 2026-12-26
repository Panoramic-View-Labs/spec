---
id: PVL-042
title: Add pre-flight oracle environment checks and legacy idiom hazard detectors
status: Done
assignee: []
created_date: '2026-12-26T08:04:00Z'
updated_date: '2026-12-26T08:12:00Z'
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
Encode lessons from `just3ws/ccs` runtime crashes into deterministic pre-flight and static checks (`panoramic audit`): Colima/Lima disk collisions, host DB port bindings (`:5432`), chained bang mutators returning `nil` (`.flatten!.compact!`), partial nil-user view guards, no-op `before_save` callbacks, commented test-suite illusions, and leftover debugger / `raise TODO` statements.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Pre-flight runner (`panoramic audit -preflight`) diagnoses port and orphan Lima disk collisions cleanly before launching legacy oracle containers
- [x] #2 Deterministic hazard checks flag chained bang mutators, partial nil guards, no-op callbacks, commented test illusions, and leftover debuggers in `ccs` and `ccs-2025-12`
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 `go test -count=1 ./...` passes `22` tests across `12` packages including `pkg/panoramic/audit`
- [x] #2 Verified against `just3ws/ccs` (`14` findings) and `just3ws/ccs-2025-12` (`15` findings including `:5432` port collision)
- [x] #3 All related changes committed with signature
<!-- DOD:END -->
