---
id: PVL-003
title: Harden spec schemas with SLO policy schema and semconv release pipeline
status: Done
assignee: []
created_date: '2026-12-22T17:54:20Z'
updated_date: '2026-12-22T19:45:13Z'
field_updated_at:
  status: '2026-12-22T19:45:13.308Z'
  content: '2026-12-22T19:45:13.308Z'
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
  - at: '2026-12-22T19:45:13Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Add panoramic.slo.v1 schema (explicit sample/window policy rules), strict catalog/outcome contract rules, and tagged artifact distribution for downstream repos.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 panoramic.slo.v1 schema added with valid and invalid conformance fixtures
- [x] #2 make validate and GitHub Actions CI pass on main
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Added schemas/panoramic.slo.v1.schema.json, valid/invalid conformance fixtures, strict additionalProperties & catalog referential rules, scripts/package_release.py, and .github/workflows/release.yml. Verified via make validate & actionlint.
<!-- SECTION:NOTES:END -->
