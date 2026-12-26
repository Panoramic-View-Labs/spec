---
title: "Cold-System Archaeology & POSIWID Report-Analysis Runners (Wave 9)"
description: "Synthesis of PVL tooling lessons from cold legacy recovery (just3ws/ccs), report-analysis runner architecture, and the iterative Wave 9 roadmap."
initiative: "Panoramic View Labs (PVL, pronounced Pavel)"
updated: "2026-12-26"
related:
  - docs/agent-sensemaking-guide.md
  - docs/diagrams/roadmap-dag.d2
  - schemas/panoramic.catalog.v1.schema.json
  - schemas/panoramic.event.v1.schema.json
---

# Cold-System Archaeology & POSIWID Report-Analysis Runners

> **The purpose of a system is what it does (Stafford Beer).** Standing up an unmapped or decade-old codebase only tests whether dependencies boot; establishing real understanding requires confronting a source-anchored hypothesis catalog with actual execution evidence and refining the map wherever behavior diverges.

---

## 1. The Product Behind the Exercise: Safe-to-Modernize MRI

Field-testing PVL against the unmapped Rails 3 / Ruby 1.9.3 codebase [`just3ws/ccs`](https://github.com/just3ws/ccs) and its runnable Docker oracle (`ccs-2025-12`) clarified the concrete category value of PVL analysis runners:

Teams rebuilding legacy systems routinely port the **remembered** application (half-finished controllers, commented specs, stale docs) instead of the **actual** runtime system. PVL resolves that gap as a four-artifact archaeological verification kit:

1. **Source-Anchored Hypothesis (`panoramic.catalog.v1`):** What routes, models, views, behavioral specs, and docs claim each domain and workflow guarantees (`panoramic catalog-export` + `panoramic verify catalog`).
2. **Zero-SDK Log & Trace Evidence (`panoramic.event.v1`):** Runtime reality extracted from existing logs (`panoramic log-project`) or OTLP spans (`panoramic otel-project`) *before* touching fragile runtime dependencies.
3. **Conformance & Fault Diff (`panoramic diff`):** Set difference separating confirmed paths, unmapped live **shadow paths**, unexercised **dead branches**, unclosed pairs, and pinned **fault hotspots** (`code_location` + exception class).
4. **Resumable Agent Handoff (`panoramic-sensemaking-report.md`):** Preserving exact anchors, dead-branch targets, AST/framework blind spots, and machine constraints so downstream engineers and agents iterate forward instead of repeating archaeology.

---

## 2. Field Observations From Cold Rails 3 Recovery (`just3ws/ccs`)

Running the full sensemaking loop on `ccs` validated core strengths while exposing sharp blind spots in static-first workflows:

| Dimension | Empirical Observation on `ccs` | Verdict |
|---|---|---|
| **Three-Account + `panoramic diff`** | Confronted initial catalog against `63` oracle HTTP requests (`212` projected events), immediately exposing `4` live shadow paths (`ActiveAdmin`, `Feature.ok?` x86 lookups, `/sponsors`, Devise scopes) and `5` unexercised branches. | **Retain & Reinforce** |
| **Zero-SDK log projection** | Even with host Ruby `4.0.10` incompatible with Ruby `1.9.3` and Colima VM startup blocked, projecting existing `development.log` lines into `panoramic.event.v1` unlocked full conformance diffing without editing legacy Ruby code. | **Shipped (`PVL-040`)** |
| **`code_location` hotspot attribution** | Both runtime `HTTP 500` errors lived inside `.haml` templates (`printable.html.haml:1` chained bang mutator returning `nil`; `submissions/index.html.haml:4` unguarded `current_user.id`) with stack traces sitting cleanly in the log. | **Shipped (`PVL-039`)** |
| **Interactive TUI bootstrap (`groma init`)** | Blocked indefinitely on scanner selection prompts (`@groma/scanner-*`), stalling headless agent recovery. | **Bypassed (`catalog-export` fallback); evolve pre-flight** |
| **AST-only extraction scope (`Graphify`)** | Skipped `169/411` files (`.haml`, `.feature`, `.yml`) and emitted `0` AST symbols on `72` declarative Ruby DSL files (`config/routes.rb`, `app/admin/*.rb`), masking the exact files where HTTP entrypoints and `500` crashes lived. | **Queued (`PVL-041`)** |
| **Pre-flight & idiom hazards** | Missed `Feature#before_save :format_name` no-op mutation, commented Cucumber specs across all `4` feature files, leftover `ruby-debug`/`raise TODO`, and `:5432` host Postgres collisions until manual inspection. | **Shipped (`PVL-042`: `panoramic audit`)** |
| **Spec-vs-Traffic parity** | Static vs. single-log diff leaves unexercised branches ambiguous between "obsolete code" and "missing test coverage" until `cohort=control` (specs) and `cohort=operational` (traffic) run side by side. | **`-compare` built (`PVL-043` In Progress; live container specs blocked on Colima)** |

---

## 3. Report-Analysis Runner Architecture

```text
  [Repository + Historical Logs / Live OTel / Test Runners]
         |                                      |
         v                                      v
  panoramic catalog-export              panoramic log-project / otel-project
  (Groma + Graphify fallback            (-profile rails|clf / OTLP spans)
   + framework DSL/view sweep [PVL-041])         |
         |                                      |
         +------------------+-------------------+
                            |
                            v
                     panoramic diff
             (matched, dead_branches, shadow_paths,
              open_pairs, fault_hotspots [PVL-039])
                            |
             +--------------+--------------+
             |                             |
             v                             v
    Refine Catalog / Map         Generate Tests & Fixes
    (shadow_paths -> 0)          (target dead_branches & fault_hotspots)
             |                             |
             +-----> panoramic verify <----+
             (catalog anchors, schema, D2, Z3)
```

---

## 4. Iterative Execution & Re-Iteration Protocol (Wave 9)

Each recovery pass MUST leave durable, machine-checked outputs so the **next iteration** starts strictly tighter than the previous pass:

1. **Iteration 1 (Shipped - `PVL-039`, `PVL-040`):**
   - Added [`pkg/panoramic/logproject`](https://github.com/panoramicviewlabs/panoramic-go/tree/main/pkg/panoramic/logproject) (`panoramic log-project -profile rails|clf`) to emit schema-validated `panoramic.event.v1` JSONL directly from legacy application/HTTP logs.
   - Enriched [`pkg/panoramic/dfgdiff`](https://github.com/panoramicviewlabs/panoramic-go/tree/main/pkg/panoramic/dfgdiff) with `FaultHotspots` (`code_location` + `exception` aggregation) and concrete `fault_hotspot:` remediation hints.
   - Verified directly on `just3ws/ccs`: re-projecting `ccs-2025-12/log/development.log` (`212` events) through `panoramic log-project` -> `panoramic diff` collapsed `shadow_paths` to `0` and automatically pinned `schedule-publication` (`app/views/schedules/printable.html.haml:1`) and `talk-submission-and-auto-speaker` (`app/views/submissions/index.html.haml:5`).
2. **Iteration 2 (`PVL-041` - Non-AST & Framework Sweeper Extraction):**
   - Extend `panoramic catalog-export` and sensemaking extraction to inspect route tables, admin DSLs (`ActiveAdmin`), template trees (`.haml`/`.erb`), and behavioral test status (counting commented vs active `.feature`/`_spec.rb` scenarios) alongside AST nodes.
3. **Iteration 3 (`PVL-042` - Pre-Flight `doctor` & Legacy Idiom Detectors):**
   - Add pre-boot environment conflict checks (VM disk collisions, disk headroom, host DB port bindings) plus deterministic static checks for discovered runtime hazards (chained bang array mutators, partial nil-user guards, no-op `before_save` transforms, leftover debuggers / `raise TODO`).
4. **Iteration 4 (`PVL-043` - Dual-Cohort Re-Iteration Loop):**
   - Compare `cohort=control` (live container spec suites + `ActiveSupport::Notifications` probes) against `cohort=operational` logs inside `panoramic diff`, closing the remaining `dead_branches` with characterization specs before beginning stack migration.
