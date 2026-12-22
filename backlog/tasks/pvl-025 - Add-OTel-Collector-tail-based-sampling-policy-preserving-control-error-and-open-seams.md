---
id: PVL-025
title: >-
  Add OTel Collector tail-based sampling policy preserving control, error, and
  open seams
status: Done
assignee: []
created_date: '2026-12-22T22:28:31Z'
updated_date: '2026-12-22T22:28:59Z'
field_updated_at:
  status: '2026-12-22T22:28:59.597Z'
  content: '2026-12-22T22:28:59.597Z'
labels:
  - wave5
  - adoption
dependencies:
  - PVL-019
priority: high
ordinal: 102000
workflow_history:
  - at: '2026-12-22T22:28:31Z'
    status: To Do
  - at: '2026-12-22T22:28:59Z'
    from: To Do
    status: Done
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Ship examples/zero-sdk/otel-collector-tail.yaml retaining 100% of control cohort, non-ok outcomes, and open/error seams while sampling high-volume operational happy paths, verified with otelcol-contrib validate.
<!-- SECTION:DESCRIPTION:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Added examples/zero-sdk/otel-collector-tail.yaml retaining control cohort, non-ok outcomes, and error boundary markers; validated via otelcol-contrib validate in make verify-cookbook and documented on /cookbook/.
<!-- SECTION:NOTES:END -->
