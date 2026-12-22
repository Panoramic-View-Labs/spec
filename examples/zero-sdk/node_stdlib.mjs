const endNs = BigInt(Date.now()) * 1_000_000n;
const startNs = endNs - 19_000_000n;

const payload = {
  resourceSpans: [{
    resource: { attributes: [{ key: "service.name", value: { stringValue: "zero-sdk-node" } }] },
    scopeSpans: [{ spans: [{
      traceId: "4bf92f3577b34da6a3ce929d0e0e4736", spanId: "2222333344445555",
      name: "payment.handoff", kind: 1,
      startTimeUnixNano: startNs.toString(), endTimeUnixNano: endNs.toString(),
      status: { code: 1 },
      attributes: [
        { key: "panoramic.journey.id", value: { stringValue: "j-zero-sdk" } },
        { key: "panoramic.run.id", value: { stringValue: "run-zero-sdk-01" } },
        { key: "panoramic.workflow.id", value: { stringValue: "zero_sdk.cookbook" } },
        { key: "panoramic.cohort", value: { stringValue: "control" } },
        { key: "panoramic.boundary.pair_id", value: { stringValue: "pair-zero-sdk" } },
        { key: "panoramic.boundary.role", value: { stringValue: "handoff" } },
      ],
    }] }],
  }],
};

const body = JSON.stringify(payload);
if (process.env.OTEL_EXPORTER_OTLP_TRACES_URL) {
  await fetch(process.env.OTEL_EXPORTER_OTLP_TRACES_URL, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body,
  });
}
process.stdout.write(body + "\n");
