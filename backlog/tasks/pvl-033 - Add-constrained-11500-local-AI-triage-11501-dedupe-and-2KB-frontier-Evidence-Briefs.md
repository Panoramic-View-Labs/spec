---
id: PVL-033
title: >-
  Add constrained :11500 local AI triage, :11501 dedupe, and <2KB frontier
  Evidence Briefs
status: Done
assignee: []
created_date: '2026-12-22T22:59:36Z'
updated_date: '2026-12-22T23:18:39Z'
field_updated_at:
  status: '2026-12-22T23:18:39.484Z'
  content: '2026-12-22T23:18:39.484Z'
labels:
  - wave7
  - local-ai
dependencies:
  - PVL-032
priority: high
ordinal: 109000
workflow_history:
  - at: '2026-12-22T22:59:36Z'
    status: To Do
  - at: '2026-12-22T23:18:39Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Use constrained JSON-schema decoding on local llama-server (:11500) plus nomic-embed (:11501) incident dedupe to serve PHI-scrubbed <2KB Evidence Briefs via zdots-ctx and ctx-mcp for frontier token conservation.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Unseen exception/interrupt clusters classify via strict JSON schema on local inference with confidence/escalation telemetry
- [x] #2 Known incident embeddings dedupe in DuckDB and surface compact PHI-safe briefs in zdots-ctx/ctx-mcp
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 Repo test and validation suite passes
- [ ] #3 All related changes committed with signature
<!-- DOD:END -->
