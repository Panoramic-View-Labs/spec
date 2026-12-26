---
id: PVL-041
title: Add non-AST framework DSL, template, and spec sweepers to catalog-export
status: To Do
assignee: []
created_date: '2026-12-26T08:04:00Z'
updated_date: '2026-12-26T08:04:00Z'
labels:
  - wave9
  - runner
  - archaeology
dependencies:
  - PVL-026
  - PVL-040
priority: high
ordinal: 117000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Extend `panoramic catalog-export` beyond code AST extractors to sweep framework route manifests (`config/routes.rb`), admin DSL definitions (`app/admin/*.rb`), template trees (`.haml`, `.erb`), and active-vs-commented test ratios (`.feature`, `_spec.rb`) so dynamic web seams are never dropped as blind spots.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 `panoramic catalog-export` surfaces route/admin/view candidates and test-health metadata on cold Rails repositories
- [ ] #2 Headless cold recovery flow requires zero interactive terminal prompts across `groma` / `graphify` / `panoramic`
<!-- AC:END -->
