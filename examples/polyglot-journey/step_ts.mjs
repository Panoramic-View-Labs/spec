import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import { pathToFileURL } from "node:url";

const tsDist = process.env.PANORAMIC_TS_DIST;
let core = null;
if (tsDist && fs.existsSync(tsDist)) {
  core = await import(pathToFileURL(tsDist).href);
}

const sink = process.env.PANORAMIC_SINK;
const cohort = process.env.PANORAMIC_COHORT === "control" ? "control" : "operational";
const traceId = process.env.OTLP_TRACE_ID || crypto.randomBytes(16).toString("hex");
const spanId = process.env.TS_SPAN_ID || crypto.randomBytes(8).toString("hex");
const traceparent = `00-${traceId}-${spanId}-01`;

const attrs = {
  journey_id: process.env.PANORAMIC_JOURNEY_ID,
  run_id: process.env.PANORAMIC_RUN_ID,
  correlation_id: process.env.PANORAMIC_CORRELATION_ID,
  workflow_id: process.env.PANORAMIC_WORKFLOW_ID || "polyglot.showcase",
  flow_id: process.env.PANORAMIC_FLOW_ID || "polyglot.showcase.v1",
  cohort,
  fixture_key: cohort === "control" ? "chaos-payment-reserve" : undefined,
  checkpoint_id: "payment.reserve",
  stage: "authorize",
  component: "panoramic-ts",
  outcome: cohort === "control" ? "degraded" : "ok",
  boundary: {
    pair_id: `pair-${process.env.PANORAMIC_RUN_ID}`,
    role: "handoff",
    uri: "node://panoramic-ts/payment",
  },
  timing: {
    duration_ms: cohort === "control" ? 210.4 : 18.7,
    handoff_latency_ms: 4.2,
  },
  otel: {
    trace_id: traceId,
    span_id: spanId,
    traceparent,
  },
  service: {
    name: "showcase-ts",
    namespace: "panoramicviewlabs",
  },
};

const ev = core
  ? core.buildEvent(attrs)
  : {
      schema_version: "panoramic.event.v1",
      observation_id: crypto.randomUUID(),
      observed_at: new Date().toISOString(),
      attempt: 1,
      ...Object.fromEntries(Object.entries(attrs).filter(([, v]) => v !== undefined)),
    };

if (sink) {
  fs.mkdirSync(path.dirname(sink), { recursive: true });
  fs.appendFileSync(sink, JSON.stringify(ev) + "\n", "utf8");
}

process.stdout.write(traceparent + "\n");
