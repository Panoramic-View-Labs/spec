# Panoramic View Specification (`spec`)

Canonical, language-neutral specification for **Panoramic View** across TypeScript, Go, Ruby, Python, Shell, and PostgreSQL.

## Contents (Planned & Initial)

- [`semconv/panoramic.yaml`](semconv/panoramic.yaml) — OpenTelemetry-inspired `panoramic.*` semantic convention registry (single source of truth for codegen and docs).
- `schemas/` — JSON Schemas for `panoramic.event.v1`, `panoramic.catalog.v1`, `panoramic.proof.v1`, and `panoramic.gate.v1`.
- `rfcs/` — `Gates and Waits` model, cohort calibration policy, and high-cardinality label rules.
- `skills/` — Canonical `panoramic-view` and `system-cartography` agent skill definitions.
