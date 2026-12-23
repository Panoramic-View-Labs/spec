---
id: PVL-024
title: >-
  Add dead-man timeout sweeper and causal ordering to panoramic-pg and
  panoramic-go
status: Done
assignee: []
created_date: '2026-12-22T22:28:31Z'
updated_date: '2026-12-23T14:13:57Z'
field_updated_at:
  status: '2026-12-23T14:13:57.020Z'
labels:
  - wave5
  - sdk
dependencies:
  - PVL-023
priority: high
ordinal: 101000
workflow_history:
  - at: '2026-12-22T22:28:31Z'
    status: To Do
  - at: '2026-12-23T13:53:22Z'
    from: To Do
    status: In Progress
  - at: '2026-12-23T14:13:57Z'
    from: In Progress
    status: Done
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Order panoramic.v_run_waterfall by causal_seq alongside timestamps and add a read-only open-pair detector plus panoramic sweeper to close expired pairs as timeout errors.
<!-- SECTION:DESCRIPTION:END -->
