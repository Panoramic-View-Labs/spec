# frozen_string_literal: true

require "json"
require "securerandom"

rb_lib = ENV["PANORAMIC_RB_LIB"]
$LOAD_PATH.unshift(rb_lib) if rb_lib && File.directory?(rb_lib)

begin
  require "panoramic_view"
  has_gem = true
rescue LoadError
  has_gem = false
end

cohort = ENV["PANORAMIC_COHORT"] == "control" ? "control" : "operational"
trace_id = ENV.fetch("OTLP_TRACE_ID") { SecureRandom.hex(16) }
span_id = ENV.fetch("RB_SPAN_ID") { SecureRandom.hex(8) }
traceparent = "00-#{trace_id}-#{span_id}-01"
run_id = ENV.fetch("PANORAMIC_RUN_ID")
journey_id = ENV.fetch("PANORAMIC_JOURNEY_ID")

attrs = {
  journey_id: journey_id,
  run_id: run_id,
  correlation_id: ENV["PANORAMIC_CORRELATION_ID"],
  workflow_id: ENV.fetch("PANORAMIC_WORKFLOW_ID", "polyglot.showcase"),
  flow_id: ENV.fetch("PANORAMIC_FLOW_ID", "polyglot.showcase.v1"),
  cohort: cohort,
  fixture_key: (cohort == "control" ? "chaos-payment-reserve" : nil),
  checkpoint_id: "settlement.commit",
  stage: "settle",
  component: "panoramic-rb",
  outcome: (cohort == "control" ? "error" : "ok"),
  boundary: {
    pair_id: "pair-#{run_id}",
    role: (cohort == "control" ? "error" : "egress"),
    uri: "pg://panoramic/runs/#{run_id}"
  },
  timing: {
    duration_ms: (cohort == "control" ? 12.0 : 41.8),
    handoff_latency_ms: 5.5
  },
  otel: {
    trace_id: trace_id,
    span_id: span_id,
    traceparent: traceparent
  },
  service: {
    name: "showcase-rb",
    namespace: "panoramicviewlabs"
  }
}

event = if has_gem && defined?(PanoramicView::Event)
          PanoramicView::Event.build(attrs)
        else
          {
            schema_version: "panoramic.event.v1",
            observation_id: SecureRandom.uuid,
            observed_at: Time.now.utc.iso8601(6),
            attempt: 1,
            **attrs.compact
          }
        end

sink = ENV["PANORAMIC_SINK"].to_s.strip
unless sink.empty?
  File.open(sink, "a") { |f| f.puts(JSON.generate(event)) }
end

puts traceparent
