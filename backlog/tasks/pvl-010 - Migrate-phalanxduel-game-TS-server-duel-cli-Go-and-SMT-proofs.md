---
id: PVL-010
title: Migrate phalanxduel/game TS server, duel-cli (Go), and SMT proofs
status: To Do
assignee: []
created_date: '2026-12-22T17:54:35Z'
labels:
  - wave3
  - adoption
milestone: m-2
dependencies:
  - PVL-002
  - PVL-005
priority: medium
type: feature
ordinal: 10000
workflow_history:
  - at: '2026-12-22T17:54:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Replace local server/src/observability/panoramic.ts and verify-smt-proofs.mjs with @panoramic-view/* and panoramic verify; instrument clients/go/duel-cli with panoramic-go.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Phalanx Duel server and Go duel-cli share one journey_id across WS sessions
- [ ] #2 SMT proof verification produces panoramic.proof.v1 certificate
- [ ] #3 Existing Phalanx Duel test suite passes
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
