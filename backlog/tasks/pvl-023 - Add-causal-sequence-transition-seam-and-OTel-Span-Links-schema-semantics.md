---
id: PVL-023
title: Add causal sequence, transition seam, and OTel Span Links schema semantics
status: Done
assignee: []
created_date: '2026-12-22T22:28:31Z'
updated_date: '2026-12-22T22:28:59Z'
field_updated_at:
  status: '2026-12-22T22:28:59.531Z'
  content: '2026-12-22T22:28:59.531Z'
labels:
  - wave5
  - foundation
dependencies:
  - PVL-019
priority: high
ordinal: 100000
workflow_history:
  - at: '2026-12-22T22:28:31Z'
    status: To Do
  - at: '2026-12-22T22:28:59Z'
    from: To Do
    status: Done
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Extend semconv/panoramic.yaml and panoramic.event.v1 with monotonic causal_seq, shared state-transition seam fields (from_state, to_state, seam), and optional OTel Span Links (N:1 batch/quorum joins) while preserving backwards compatibility.
<!-- SECTION:DESCRIPTION:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Added panoramic.causal.seq, panoramic.transition.* semconv + optional causal_seq, transition, and otel.links[] to panoramic.event.v1.schema.json, regenerated 6 language targets, added valid causal-transition fixture.
<!-- SECTION:NOTES:END -->
