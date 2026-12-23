---
name: system-cartography
description: Map, visualize, and audit a system's architectural topology, relational graph, database consistency, and bounded contexts using ERDs, model annotations, Groma C4 maps, Graphify call graphs, Graphviz, and Mermaid/D2.
license: Apache-2.0
compatibility: Works with Antigravity, Claude Code, OpenAI Codex CLI, Gemini CLI, Oh-My-Pi, Groma, Graphify, and D2.
metadata:
  author: Mike Hall <mike@just3ws.com>
  version: "1.0.0"
  repository: https://github.com/panoramicviewlabs/spec
  homepage: https://panoramicviewlabs.github.io/system-as-machine/
  tags: system-cartography,architecture,erd,d2,groma,graphify,postgresql
---

# System Cartography & Schema Topology

System Cartography maps the empirical terrain of data models, relationships, and persistence guarantees across software systems. It bridges operational execution and empirical observation by maintaining living schema diagrams, top-of-file model annotations, and bounded-context maps.

---

## 1. Core Principles

1. **Map Reality, Not Aspirations**:
   The database schema is ground truth. Cartography reflects actual foreign keys, constraints, nullability, and tables in persistence.

2. **Top-of-File Model Annotations (`head` insight)**:
   Keep columns, types, defaults, constraints, and indexes visible at the top of data model files (`AnnotateRb`, schema headers) so both humans and AI agents inspect exact persistence shape in one read.

3. **Multi-Format Visual Artifacts**:
   - `erd.svg` / `.d2`: Scalable vector topology diagrams kept fresh in CI (`panoramic verify diagrams`).
   - Bounded-context sliced diagrams in `docs/architecture/diagrams/`.

4. **Decompose into Bounded Contexts**:
   Monolithic schema diagrams obscure subsystem seams. Maintain both system-wide maps and bounded-context slices.

---

## 2. Standard Verification & Audit Loop

- **Schema & Constraints**: Run framework constraint checks (e.g., `database_consistency`, SQL `CHECK` constraints, immutability triggers in `panoramic-pg`).
- **Diagram Freshness**: Enforce compiled topology parity via `panoramic verify diagrams` or version/reconfirmation headers (`check-diagram-freshness`).
- **C4 Architecture & AST Graph**:
  - `groma scan --plain`: Maintain C4 system/container/component models in `groma/architecture.json`.
  - `graphify update .`: Build the structural AST knowledge graph (`graphify-out/graph.json`) and reconcile cross-module Ruby edges via `zdots-graph-ruby-edges` where namespace splitting occurs.

---

## 3. System Map Documentation

Maintain architectural topology in `docs/architecture/system-map.md`, covering:
- Visual cartography index with diagram links.
- Bounded-context domain breakdown and invariants.
- High-in-degree / high-out-degree hub tables and state machines.
- Regeneration and verification CLI commands.
