# Agent Integration & Sensemaking Guide for Pavel

This guide explains how any AI coding agent or specialist persona across harnesses (**Antigravity (`agy`)**, **Codex CLI (`codex`)**, **Claude Code (`claude`)**, **Gemini CLI (`gm`)**, and **Oh-My-Pi (`zomp`)**) integrates with **Pavel** and applies **Panoramic View Labs (`PVL`)** sensemaking to a real software system.

The goal is practical: turn collaborative conversations with the human operator and direct inspection of running systems into concrete, falsifiable **ingress**, **egress**, **interrupt/error**, and **state-transition** instrumentation candidates anchored to production code, schemas, and traces.

---

## 1. Connecting Named Agents to Pavel and PVL Tooling

Whether operating directly as **Pavel** (the Panoramic View specialist agent) or collaborating across multi-agent review workflows, every harness (`agy`, `codex`, `claude`, `gm`, `zomp`) shares the same contract layers and explicit role delineation:

### Minimal Complete Collaborating Roster & Delineation

| Role | Primary Ownership | Explicit Boundary (Distinct From Sibling Roles) |
|---|---|---|
| **Human Operator** | Real-world intent, one-way-door decisions, signed commits, publication consent | Retains final authority when evidence is ambiguous or consequential; agents never close high-risk gates unilaterally. |
| **Pavel** (`Panoramic View Specialist`) | Runtime signal continuity (`panoramic.event.v1`), cohort isolation (`operational` vs `control`), `NO DATA` integrity, sampling/queue bounds, and Three-Account + `panoramic.narrative.tension` diffs | Owns **dynamic observed behavior and calibration** rather than rewriting static architecture maps or self-certifying builds. |
| **System Cartographer** | Static and implemented structure: C4/Groma containers, Conway ownership planes, Graphify AST paths (`EXTRACTED` vs `INFERRED`), and lateral state dependencies | Owns **static code/system topology** rather than live runtime cohort statistics or collector sampling calibration (Pavel's scope). |
| **Seam & Provenance Analyst** | Primary source recovery, historical artifact provenance, citation verification, and discovering natural refactoring/instrumentation seams | Grounds claims in inspected files, transcripts, and commits rather than forward pruning or schema governance. |
| **Canon & Contract Arbiter** | Draft 2020-12 JSON Schemas, semantic conventions, canonical identity declarations, and explicit contract halts (`canonical-surface-steward` execution) | Governs **declared specifications and boundaries**; halts any claim or surface change lacking an underlying contract. |
| **Boundary & Privacy Auditor** | Secret/PHI scrubbing, metric label-cardinality hygiene (no IDs, titles, or file paths in metric/alert labels), and public containment | Enforces **safety boundaries** across telemetry, local AI contexts, and public repositories before publication. |
| **Adversarial Skeptic** | Premise challenge, counterexample hunting, cross-model / hostile-judge challenge, and detecting Goodhart drift or generative over-stitching | Supplies critical pressure; critiques serve as investigative leads rather than independent proof. |
| **Verification Gatekeeper** | Deterministic CI suites, `Z3` unsat proofs, replay hashes, accessibility/browser checks, and pre-push freshness gates | Enforces **executable pass/fail and invariant checks** before code, docs, or releases ship. |
| **Council Steward** | Minimal quorum orchestration, audience legibility, proportional scope (`Via Negativa`), handoff continuity, and lesson/context pruning | Coordinates who reviews what and prunes stale context bloat (`Careful Bonsai Pruning`) without overruling evidence or human judgment. |

### Counterbalancing Role Tension & Lift Map

Like opposing fan blades pitched at an angle, roles generate upward **lift** (verified reality) only when each specialty's blind spot is actively checked by an adjacent role rather than flattening into unchecked agreement:

![Counterbalancing Role Architecture: Strengths vs Blind-Spot Checks](docs/diagrams/svg/agent-role-lift-and-tensions.svg)

| Role | Superpower (What It Scoops Up) | Inherent Failure Mode (When Flat / Unchecked) | Checked By (Counter-Type) |
|---|---|---|---|
| **Human Operator** | Somatic stakes, exogenous novelty, one-way-door judgment | **The words gap** without exact formalisms or runtime proof | **Adversarial Skeptic**, **Pavel**, **Verification Gatekeeper** |
| **Council Steward** | Minimal quorum, proportional pacing (`Via Negativa`), Bonsai Pruning | Smoothing over real dissent into premature agreement | **Canon & Contract Arbiter**, **Human Operator** |
| **System Cartographer** | Static C4 topology, Conway planes, Graphify AST paths | Sees theoretical or dead paths; blind to live waits and traffic | **Pavel** (exposes shadow/dead routes in live telemetry) |
| **Pavel** (`PVL Specialist`) | Runtime cohorts (`control` vs `operational`), 4% drops, Three-Account diffs | Confusing small or skewed samples with structural truth | **Adversarial Skeptic**, **System Cartographer** |
| **Seam & Provenance Analyst** | Primary files, historical transcripts, natural structural joints | Hoarding archival volume into context bloat | **Council Steward** (`Careful Bonsai Pruning`) |
| **Boundary & Privacy Auditor** | Secret/PHI scrubbing, low-cardinality metrics, TMI safety | Over-suppressing useful diagnostic clues into silence | **Pavel**, **Council Steward** |
| **Adversarial Skeptic** | Exposing over-stitching, Goodhart drift, stale narrative specs | Analysis paralysis / pure critique with no forward slice | **Verification Gatekeeper** (forces testable assertions) |
| **Canon & Contract Arbiter** | Draft 2020-12 schemas, semconv invariants, contract halts | `Map != Territory`: guarding outdated specs after reality shifts | **Adversarial Skeptic**, **Pavel** |
| **Verification Gatekeeper** | Deterministic CI, `Z3 unsat`, replay hashes, Playwright checks | Certifying mocked green rituals (**cargo-cult passing**) | **Adversarial Skeptic**, **Boundary & Privacy Auditor** |

### Shared Harness Contract Layers

| Capability Layer | Where It Lives | How Agents Use It |
|---|---|---|
| **Behavioral & Role Skill** | `.agents/skills/panoramic-view/SKILL.md` (and global harness symlinks under `~/.claude/skills/`, `~/.codex/skills/`, `~/.gemini/skills/`) | Loads Pavel's read-only guardrails, sensemaking loop, pairing rules, and harness attribution conventions. |
| **Open Contracts & Semconv** | `panoramicviewlabs/spec` (`semconv/panoramic.yaml`, `schemas/panoramic.*.v1.schema.json`) | Defines exact `panoramic.*` attributes, Draft 2020-12 envelopes, and `panoramic.catalog.v1` source-anchor schemas. |
| **Knowledge & Recommendations** | `zdots-ctx` (`query`, `hydrate`, `add-lesson`, `recommend`) and MCP server `ctx-mcp` (`ctx_query`, `ctx_hydrate`, `ctx_recommendations`) | Hydrates prior architectural lessons and queries synthesized operational recommendations before proposing new changes. |
| **Structured Friction Intake** | `zdots-issue --type error\|request\|friction --reporter <agent>` | Persists agent-discovered gaps to `operational_feedback` and `zdots` backlog tickets without silent drops. |
| **Cross-Harness Continuity** | `~/.config/adots/handoffs/YYYY-MM-DD.md` + `panoramic gates stamp --owner <agent>` | Transfers active state between harnesses and records tool-verified gate timestamps (`panoramic.gate.v1`). |
| **Empirical Verification** | `panoramic otel-project`, `panoramic ingest-pg`, `panoramic verify catalog\|z3\|diagrams` | Projects vanilla OTLP traces into PostgreSQL analytical views and checks anchors, invariants, and diagrams against code. |

> **Retired surface note:** `zdots-bus` and `zdots-ctx bus-post` / `bus-read` were retired in `zdots` commit `1eca3643`. Agents coordinate asynchronously via `zdots-ctx`, `zdots-issue`, `backlog/`, and `~/.config/adots/handoffs/`.

---

## 2. The Human-Agent Sensemaking Loop

Never start instrumentation by sprinkling spans randomly or renaming abstractions from memory. Run a four-step collaborative loop that keeps conversation and production reality locked together:

### Step 1: Elicit the Human's Mental Model First
In conversation with the operator, surface four explicit facts for the target workflow:
1. **Actor and goal:** Who initiates the workflow (customer, operator, cron, webhook, agent) and what concrete outcome defines success?
2. **Expected discrete path:** What stages does the stakeholder believe the request traverses from start to finish?
3. **Suspected blind spots:** Where do silent drops, manual retries, unowned waits, or conflicting interpretations happen today?
4. **Explicit unknowns:** What parts of the system is the human unsure about? Record unknowns explicitly instead of guessing.

### Step 2: Inspect the Discrete Implemented Path Using Groma and Graphify
Use structural graph and architecture tools before reading raw files one by one:
- **Groma (`groma.md` C4 & Flow map):** When `groma/` is already initialized, run `groma scan --plain`, `groma find <workflow>`, and `groma lint --plain` to surface containers, external systems, existing `flows`, and Conway fracture planes (where ownership crosses containers or external systems). During conversation, co-author candidate flows and directed edges via `groma draft` / `groma add flow`, then promote verified links with `groma accept` (and connect work items via `groma agent-instructions backlog`). Note that `groma init` prompts interactively for scanner packages (`@groma/scanner-*`), so unattended/cold recovery runs should inspect `graphify` first instead of blocking on `groma init`.
- **Graphify (`graphify-out/graph.json` AST + semantic graph):** Run `graphify update .` (AST-only), `graphify query "<workflow>" --dfs --seed <entry>` to trace discrete call paths, `graphify path "<CandidateIngress>" "<CandidateEgress>"` to verify whether an unbroken structural route exists, `graphify affected "<TransitionNode>"` to measure blast radius before changing shared code, and `graphify explain "<Node>"` to separate `EXTRACTED` (deterministic AST) facts from `INFERRED`/`AMBIGUOUS` edges.
- **Cold-repo fallback (`panoramic catalog-export`):** On legacy or unmapped repositories without `groma/systems/`, run `panoramic catalog-export -root . -system <id>` after `graphify update .` to emit a directory-grouped (`domain_type: "graphify_directory"`) candidate `panoramic.catalog.v1` baseline anchored to verified AST source bounds.
- **Mandatory DSL & spec-file sweep for dynamic/legacy stacks:** AST extractors yield zero symbols on declarative DSL files (e.g., Rails `config/routes.rb`, ActiveAdmin definitions, callbacks) and skip behavioral specs (`.feature`, `.erb`, `.yml`) where the real external contract hides. Always pair `graphify` output with direct inspection of route definitions, authorization matrices (`Ability`/policies), mailers/jobs, and behavioral feature specs.

Record from those graphs and the underlying `file:line` slices:
- Entry points (HTTP routes, CLI entrypoints, queue consumers, cron schedules, UI events)
- State persistence writes (`UPDATE`/`INSERT` transitions, status enums, workflow ledgers)
- Cross-process handoffs (job queues, webhooks, subprocess invocations, external APIs)
- Exit points, cancellation paths, timeouts, retry dead-letters, and exception handlers

### Step 3: Reconcile the Three Accounts + Narrative Tension (Find the Delta)
Place three accounts side by side with the process's **stated narrative** (`panoramic.catalog.v1` `narrative` block or `panoramic.narrative.ref`):
1. **Stated narrative (`stated_purpose`, `promise`, `assumptions`, `non_goals`, `consequence_if_broken`, `acceptable_interrupts`)**: Why this process exists for the human/business, what goals and external assumptions it depends on, and what end-state it claims to guarantee (composed cleanly via `composes` / `parent_asset_id` just like trace -> span -> child span).
2. **Implemented domain model** (from `file:line` source and DB schema).
3. **Observed runtime behavior** (from OTLP traces, logs, `panoramic.v_boundary_pairs`, or SQL tables).

Never reduce an incident to isolated numbers when stated narrative and observed signal disagree. Evaluate the explicit **narrative tension** (`panoramic.narrative.tension`):
- **`aligned`**: Observed runtime closure satisfies `promise` within documented bounds.
- **`broken_promise`**: External status looks nominal (`HTTP 200`, `open=1` silent drop, or swallowed error) while violating the stated workflow guarantee.
- **`unaccounted_delay`**: Work eventually finishes, yet `wait_ms` stalls outside `acceptable_interrupts`.
- **`silent_drift`**: Runtime executes branches or outcomes not mentioned by `narrative`.
- **`stale_narrative`**: Code and Z3 specs evolved intentionally while the human-stated narrative documentation remained out of date.

Every contradiction between what the process says it exists to do and what the observed signal proves becomes both a candidate instrumentation seam and a structured **agent-human dialogue question**.

### Step 4: Derive Concrete Candidates and Correlate to Reality
Every recommendation or mapping proposal generated from the conversation must cite exact production evidence (`repo`, `path`, `start_line..end_line`, SQL table/view, or live OTLP span name) so it can be audited in `panoramic.catalog.v1` (`panoramic verify catalog`) or proved via `panoramic otel-project`.

---

## 3. Identifying Candidate Ingress, Egress, Interrupts, and Shared State-Transition Seams

When dissecting a discrete workflow, classify candidate instrumentation points into four structural roles from `panoramic.boundary.role`:

| Candidate Role | Schema Mapping | What to Look For in Production Code |
|---|---|---|
| **Ingress (`ingress`)** | `boundary.role = "ingress"`, new or resumed `journey_id` / `run_id` | First validated entry into a bounded process or state (request validation, job dequeue/claim, state entry commit). |
| **Egress (`egress`)** | `boundary.role = "egress"`, closes matching `pair_id` | Committed terminal outcome of that scope (HTTP commit, finalized ledger write, handoff acknowledgment, state completion). |
| **Interrupt / Error (`error` or `gate` interrupt)** | `boundary.role = "error"` (or `gate.disposition` in `held \| deferred \| rejected \| failed`) | Non-happy exit where execution halts, times out, fails fail-closed, waits on human approval, or routes to dead-letter/retry. |
| **Handoff (`handoff`)** | `boundary.role = "handoff"`, preserves `correlation_id` + `TRACEPARENT` | Asynchronous boundary transfer across threads, queues, webhooks, or subprocesses where parent execution returns before child execution finishes. |

### The Shared Point: State Change Coupled to Next-State Ingress

In stateful systems, transitions are not isolated voids between steps. The most reliable instrumentation seam in a discrete workflow is the **shared boundary where a state change commits and immediately initiates ingress into the next state**:

```text
  [State A active]
        |
        v  (validated transition commit / atomic DB write / accepted command)
  +------------------------------------------------------------------+
  | SHARED TRANSITION SEAM (carry journey_id, run_id, correlation_id)|
  |  1. Close / transition State A (egress or handoff for pair A)    |
  |  2. Open State B ingress (new pair B for State B -> Egress B)    |
  +------------------------------------------------------------------+
        |
        +---> happy continuation -----> [State B active] ---> (egress B)
        |
        +---> interrupt / guard fail -> [Explicit Error / Held Gate]
```

**Why instrument the shared transition seam?**
- **Zero blind gap between states:** If State A closes separately *before* State B starts, crashes in between vanish. Coupling State A's transition outcome directly to State B's `ingress` (inside the same validated transition handler or transaction post-commit seam) keeps the causal chain unbroken.
- **Discrete alignment to one goal:** Multiple sub-steps inside a process can emit checkpoints under the same `journey_id`, while each major state span carries its own explicit `pair_id`.

---

## 4. Pairing Cardinality & Distributed Egress Rules

Real distributed workflows rarely look like one simple function call:
- **Multiple ingresses can enter the same process:** A media workflow might enter via web upload, watch-folder poll, or CLI backfill (`actor_kind = human | cron | cli`).
- **Multiple egresses or interrupts can leave the same process:** A loan flow or pipeline stage might end in `approved`, `rejected`, `held`, or `failed`.
- **An egress decision can be distributed:** Separate workers, policy validators, or external webhooks may determine when the process finishes.

### The Core Pairing Rule (`v_boundary_pairs` Invariant)

In `panoramic-pg` (`panoramic.v_boundary_pairs`), closure is evaluated strictly per `boundary_pair_id`:

```sql
BOOL_OR(b.boundary_role = 'ingress')
AND BOOL_OR(b.boundary_role IN ('egress', 'error')) AS is_closed
```

Because pairing groups on `boundary_pair_id`, enforce these design rules when recommending candidate pairs:

1. **Default goal: One `ingress` to one `egress` (or `error`) per `pair_id`.**
   Do not reuse a single static `pair_id` across competing entry paths or unrelated exit branches. Each concrete execution instance of a bounded scope generates or derives a distinct `pair_id` so one `ingress` resolves to one `egress` or explicit `error`.
2. **Multiple ingresses/egresses serving one goal share `journey_id`, not `pair_id`.**
   Give the shared business lifecycle one stable `panoramic.journey.id`. Let each specific path (for example UI submit vs. retry enqueue) bind its own `(run_id, pair_id)` to its matching terminal `egress` or interrupt `error`.
3. **Distributed decisions and complicated mappings isolate fan-out with nested runs:**
   If one outer `ingress` fans out across multiple distributed evaluators or services to reach an egress decision:
   - Keep **one outer `1:1` `pair_id`** for the overarching business intent (`journey.ingress` <-> `journey.egress | error`), owned by the coordinating boundary.
   - Spawn each distributed worker/branch with its own child `run_id` (`parent_run_id` set to the coordinator `run_id`), shared `correlation_id`, and its own `1:1` child `pair_id` (`branch.ingress` <-> `branch.egress | error`).
   - Only when an architecture explicitly fuses many unrelated upstream signals into one aggregate quorum (`N:1` join, or batch dequeue) or splits one trigger into asynchronous independent completions (`1:N` scatter) should you model a documented compound ingress/egress mapping. Use **OpenTelemetry Span Links** alongside `panoramic.correlation.id` to link multiple upstream `(trace_id, span_id)` contexts into one batch/quorum span without overloading tree-only `traceparent`, and document the expected quorum/branch rules in the flow contract and Z3 invariant.

---

## 5. Classic Systems Patterns & State-of-the-Art Verification Extensions

When deriving instrumentation and recommendations, pair Pavel's workflow model with these proven practices:

1. **Conway Fracture Planes (Groma + Graphify Communities):** Cross-reference Groma container/external-system boundaries with Graphify community boundaries. Whenever execution crosses an ownership or container seam, nominate a `handoff` + `ingress` + `egress` boundary pair first.
2. **Harel Statecharts & Mealy-vs-Moore Seam Discipline:** Distinguish guard evaluation from state commitment so an `egress` / `next ingress` emission fires strictly *after* the transactional commit or enqueue succeeds, preventing phantom transitions on rollback.
3. **Timeout & Dead-Man Sweepers:** A hung distributed step should not leave `is_closed = false` indefinitely. Nominate an explicit deadline/sweeper edge emitting `boundary.role = "error"` (`error_code = "timeout"`) alongside cancellation interrupts.
4. **Tail-Based Collector Sampling Guardrails:** Under high volume, head sampling drops rare silent failures. Configure collector tail-sampling policies to keep `100%` of `cohort = "control"`, `outcome != "ok"`, and open/unclosed boundary pairs while sampling steady happy paths.
5. **Process Mining & Static-to-Runtime Drift Diff:** Compare authored `groma` flows and `graphify path` predictions against runtime `panoramic.observations` ordered by `(journey_id, run_id, observed_at)` (a Directly-Follows Graph / event log) to expose undocumented retries, skipped states, or dead branches.
6. **Causal Ordering Beyond Wall Clocks:** Do not rely on wall-clock timestamps alone across distributed workers; pair timestamps with `panoramic.attempt`, monotonic step ordinals, and parent/correlation IDs to stay immune to clock skew.

---

## 6. Turning Sensemaking Into Grounded Recommendations and Mappings

When an agent completes a sensemaking pass with the human, follow this concrete output contract:

1. **Draft grounded `panoramic.catalog.v1` candidates (`lifecycle: "candidate"`):**
   - Anchor every proposed `ingress`, `egress`, `error`, or `decision_gate` to real `repo`, `path`, `start_line`, and `end_line` values inspected in this session.
   - Run `panoramic verify catalog` to verify every line range matches the checked-out revision (`reviewed_source_revision`).
2. **Map discrete `pair_id` couplings and transition seams:**
   - Show for each workflow slice: `Source Ingress` -> `Shared State-Transition Seam` -> `Candidate Egress / Interrupt Roles`, explicitly labeling `journey_id`, `run_id`, `pair_id`, `correlation_id`, and any nested `parent_run_id` fan-out.
   - Highlight where existing code lacks an explicit closing `egress` or `error` (silent-drop candidates) or mixes `cohort=control` into `operational`.
3. **Keep instrumentation additive and non-invasive first:**
   - Prefer standard OpenTelemetry `panoramic.*` span attributes (`panoramic otel-project`, OTTL collector transform rules, or thin stdlib wrappers) before proposing invasive framework refactors.
   - Check transition invariants with Z3 (`panoramic verify z3`) before modifying stateful code.
4. **Persist validated insights across the toolchain:**
   - File missing observability hooks or cross-repo blockers with `zdots-issue --type request|friction --reporter <agent>`.
   - Record verified architectural mappings via `zdots-ctx add-lesson` / `add-methodology` and review `zdots-ctx recommend` (`ctx_recommendations` in `ctx-mcp`) so future agents across `agy`, `codex`, `claude`, `gm`, and `zomp` inherit the refined map.
   - Summarize active open candidates and next verification commands in `~/.config/adots/handoffs/YYYY-MM-DD.md`.

---

## 7. Evidence-Gated Work Loop for Reliable Agent Environments

Grounded in [All Code Is Slop (Except Mine)](https://www.youtube.com/watch?v=O_zcc6Xl12g) and Panoramic View's three truth accounts, treat agent trust as an **evidence-gated cycle** rather than a ladder where confidence rises automatically just because steps finished:

![Evidence-Gated Work Loop](docs/diagrams/svg/evidence-gated-work-loop.svg)

1. **Frame:** Clarify what the actor is trying to do and question what might be the wrong framing before instrumenting; compare intended workflow with implementation and runtime reality.
2. **Map:** Connect intended paths to implemented seams (or breadcrumbs, section anchors, related work, and return paths on reader surfaces).
3. **Check:** Turn repeated corrections into schemas, tests, lint rules with clear fix guidance, or explicit boundaries rather than prose rules agents must remember.
4. **Observe:** Inspect screenshots, layout reflow/overflow checks, trace waterfalls (`control` vs. `operational`), test results, and rich gate dispositions (`held`, `deferred`, `rejected`, `failed`, `NO DATA`).
5. **Evidence Gate -> Widen, Judge, or Revise:**
   - **Yes, within scope:** Widen automation only across checked, observable paths; any newly exposed failure loops back into **Revise the map or check**.
   - **Unclear or consequential:** Route to **Human judgment** for ambiguity and one-way-door decisions.
   - **No:** Explicitly revise the map, contract, or check and re-enter at **Map**.

*Discipline:* Treat cross-model critiques and derivative exploration prompts as leads to investigate, never as evidence. Map the gap, make the behavior checkable, inspect observed artifacts, then widen trust.
