# Mental Model: Circuit Boards, Nested State Machines, and Namespaced Graphs

Panoramic View treats a distributed system like a **multi-layer printed circuit board (PCB)** whose behavior is governed by **nested state machines** and modeled with the structural hygiene of **namespaced schemas (XML/DTD-style composability)**:

1. **Layers as Circuit Planes**:
   - Runtime layers (TypeScript/Node.js, Go, Ruby/Rails, Python, Shell) and persistence layers (PostgreSQL) are distinct planes connected by explicit vias/traces (`panoramic.boundary.*` pairs: `ingress` ↔ `egress` / `handoff` / `gate` / `error`).
   - Shared resources (`kafka://...`, `pg://...`, `solid_queue://...`) act as **intersection hubs** where traces converge and fan out.
2. **Clean Nesting & Orthogonal Rotation**:
   - Like well-formed XML nodes (`journey` → `run` → `checkpoint` / `gate` → `nested run`), identities nest cleanly without flattening away ownership or attempt boundaries.
   - Cross-cutting concerns (`panoramic.identity`, `panoramic.workflow`, `panoramic.cohort`, `panoramic.timing`, `panoramic.gate`) live in an explicit **`panoramic.*` / `panoramic` namespace** so views can be rotated along *any* axis (journey timeline, intersection hub, cohort calibration, or human/agent `Gates & Waits`) without rewriting the emitter.
3. **Schemas as DTDs (Fail-Closed Contracts)**:
   - JSON Schemas (`schemas/*.schema.json`), `semconv/panoramic.yaml`, Z3 `.smt2` proofs, and PostgreSQL `CHECK` + immutability triggers act as the machine-enforced grammar. Invalid shapes fail at the boundary instead of silently drifting.
4. **The Path of *Wu Wei***:
   - Each runtime adapter follows the native grain of its host language and tooling (`context.Context` + `slog` in Go, `contextvars` in Python, `ActiveRecord`/migrations in Rails, pure SQL + triggers in PostgreSQL, JSONL + OTLP over standard pipes) with zero forced framework ceremony.
