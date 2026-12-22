---
id: PVL-001
title: Establish PVL org, semconv registry, and Draft 2020-12 schemas
status: Done
assignee: []
created_date: '2026-12-22T17:54:19Z'
updated_date: '2026-12-22T17:54:34Z'
field_updated_at:
  status: '2026-12-22T17:54:34.389Z'
  content: '2026-12-22T17:54:34.389Z'
labels:
  - wave1
  - foundation
milestone: m-0
dependencies: []
priority: high
type: feature
ordinal: 1000
workflow_history:
  - at: '2026-12-22T17:54:19Z'
    status: To Do
  - at: '2026-12-22T17:54:34Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Create Panoramic-View-Labs org repos, OTel-inspired panoramic.* semantic conventions, JSON Schemas (event/catalog/proof/gate v1), and multi-language codegen.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Org and 8 private repos created and signed-pushed under Panoramic-View-Labs
- [x] #2 semconv/panoramic.yaml and 4 JSON Schemas pass make validate
- [x] #3 Generated constants syntax-checked for TS, Go, Ruby, Python, Shell, and Docs
<!-- AC:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Initialized 8 private repos under Panoramic-View-Labs; landed semconv/panoramic.yaml, 4 Draft 2020-12 schemas, 5+2 fixtures, and 6 codegen targets in spec@60e27e1 (make validate passed).
<!-- SECTION:FINAL_SUMMARY:END -->
