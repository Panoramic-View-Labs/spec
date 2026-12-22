---
id: PVL-010
title: Migrate phalanxduel/game TS server, duel-cli (Go), and SMT proofs
status: Done
assignee: []
created_date: '2026-12-22T17:54:35Z'
updated_date: '2026-12-22T18:38:11Z'
field_updated_at:
  status: '2026-12-22T18:38:11.656Z'
  content: '2026-12-22T18:38:11.656Z'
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
  - at: '2026-12-22T18:22:58Z'
    from: To Do
    status: In Progress
    checked: {ac: [1, 2]}
  - at: '2026-12-22T18:38:11Z'
    from: In Progress
    status: Done
    checked: {ac: [3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Replace local server/src/observability/panoramic.ts and verify-smt-proofs.mjs with @panoramicviewlabs/* and panoramic verify; instrument clients/go/duel-cli with panoramic-go.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Phalanx Duel server and Go duel-cli share one journey_id across WS sessions
- [x] #2 SMT proof verification produces panoramic.proof.v1 certificate
- [x] #3 Existing Phalanx Duel test suite passes
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
2026-12-22: Refactored Phalanx Duel server/src/observability/panoramic.ts onto @panoramicviewlabs/core, clients/go/duel-cli onto panoramic-go, and scripts/ci/verify-smt-proofs.mjs onto panoramic verify z3 (check-go-clients.sh, server build+typecheck, vitest 6/6, eslint 0 errors, prettier, 8/8+1/1 Z3 passed). Uncommitted in phalanxduel/game.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Refactored Phalanx Duel (server/src/observability/panoramic.ts -> @panoramicviewlabs/core, clients/go/duel-cli -> panoramic-go, verify-smt-proofs.mjs -> panoramic verify z3) in phalanxduel/game@3329cfdc; verify:quick, check-go-clients.sh, vitest (6/6), and Z3 proofs passed.
<!-- SECTION:FINAL_SUMMARY:END -->
