---
id: PVL-024
title: >-
  Add dead-man timeout sweeper and causal ordering to panoramic-pg and
  panoramic-go
status: To Do
assignee: []
created_date: '2026-12-22T22:28:31Z'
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
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Order panoramic.v_run_waterfall by causal_seq alongside timestamps and add a read-only open-pair detector plus panoramic sweeper to close expired pairs as timeout errors.
<!-- SECTION:DESCRIPTION:END -->
