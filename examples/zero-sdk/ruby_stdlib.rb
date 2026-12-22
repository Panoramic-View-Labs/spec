require "json"
require "net/http"

end_ns = Process.clock_gettime(Process::CLOCK_REALTIME, :nanosecond)
start_ns = end_ns - 15_000_000

payload = JSON.generate({
  resourceSpans: [{
    resource: { attributes: [{ key: "service.name", value: { stringValue: "zero-sdk-ruby" } }] },
    scopeSpans: [{ spans: [{
      traceId: "4bf92f3577b34da6a3ce929d0e0e4736", spanId: "4444555566667777",
      name: "ledger.egress", kind: 1,
      startTimeUnixNano: start_ns.to_s, endTimeUnixNano: end_ns.to_s,
      status: { code: 1 },
      attributes: [
        { key: "panoramic.journey.id", value: { stringValue: "j-zero-sdk" } },
        { key: "panoramic.run.id", value: { stringValue: "run-zero-sdk-01" } },
        { key: "panoramic.workflow.id", value: { stringValue: "zero_sdk.cookbook" } },
        { key: "panoramic.cohort", value: { stringValue: "control" } },
        { key: "panoramic.boundary.pair_id", value: { stringValue: "pair-zero-sdk" } },
        { key: "panoramic.boundary.role", value: { stringValue: "egress" } }
      ]
    }] }]
  }]
})

if (ep = ENV["OTEL_EXPORTER_OTLP_TRACES_URL"]) && !ep.empty?
  Net::HTTP.post(URI(ep), payload, "Content-Type" => "application/json")
end
puts payload
