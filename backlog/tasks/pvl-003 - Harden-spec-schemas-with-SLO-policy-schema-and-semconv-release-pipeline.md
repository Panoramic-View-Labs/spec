---
id: PVL-003
title: Harden spec schemas with SLO policy schema and semconv release pipeline
status: To Do
assignee: []
created_date: '2026-12-22T17:54:20Z'
labels:
  - wave1
  - foundation
milestone: m-0
dependencies:
  - PVL-001
priority: high
type: enhancement
ordinal: 3000
workflow_history:
  - at: '2026-12-22T17:54:20Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Add panoramic.slo.v1 schema (explicit sample/window policy rules), strict catalog/outcome contract rules, and tagged artifact distribution for downstream repos.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 panoramic.slo.v1 schema added with valid and invalid conformance fixtures
- [ ] #2 make validate and GitHub Actions CI pass on main
<!-- AC:END -->
