---
id: PVL-019
title: Zero-SDK Cookbook and OTel Collector OTTL edge-mapping recipes
status: Done
assignee: []
created_date: '2026-12-22T21:21:28Z'
updated_date: '2026-12-22T21:48:59Z'
field_updated_at:
  status: '2026-12-22T21:48:59.766Z'
  content: '2026-12-22T21:48:59.766Z'
labels:
  - wave4
  - education
  - otel
milestone: m-3
dependencies:
  - PVL-018
priority: medium
type: docs
ordinal: 18000
workflow_history:
  - at: '2026-12-22T21:21:28Z'
    status: To Do
  - at: '2026-12-22T21:48:59Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Document copy-pasteable vanilla OTel SDK snippets (Go, TS, Ruby, Python, curl) and OTel Collector OTTL transform rules that emit panoramic.cohort and panoramic.boundary.* without any custom PVL library.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Zero-SDK snippets verified for Go, TS, Ruby, Python, and curl OTLP
- [x] #2 OTel Collector OTTL transform processor example tested against collector config schema
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Added verified zero-SDK stdlib/curl OTLP emitters (Shell/Go/Node/Python/Ruby) + otelcol-contrib OTTL transform processor config in examples/zero-sdk/ (make verify-cookbook passes), and published /cookbook/ on panoramicviewlabs.github.io.
<!-- SECTION:NOTES:END -->
