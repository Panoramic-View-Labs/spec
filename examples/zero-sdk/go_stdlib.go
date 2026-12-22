package main

import (
	"bytes"
	"encoding/json"
	"fmt"
	"net/http"
	"os"
	"time"
)

func main() {
	end := time.Now().UTC().UnixNano()
	start := end - int64(22*time.Millisecond)
	payload, _ := json.Marshal(map[string]any{
		"resourceSpans": []any{map[string]any{
			"resource": map[string]any{"attributes": []any{
				map[string]any{"key": "service.name", "value": map[string]any{"stringValue": "zero-sdk-go"}},
			}},
			"scopeSpans": []any{map[string]any{"spans": []any{map[string]any{
				"traceId": "4bf92f3577b34da6a3ce929d0e0e4736", "spanId": "1111222233334444",
				"name": "worker.authorize", "kind": 1,
				"startTimeUnixNano": fmt.Sprintf("%d", start), "endTimeUnixNano": fmt.Sprintf("%d", end),
				"status": map[string]any{"code": 1},
				"attributes": []any{
					map[string]any{"key": "panoramic.journey.id", "value": map[string]any{"stringValue": "j-zero-sdk"}},
					map[string]any{"key": "panoramic.run.id", "value": map[string]any{"stringValue": "run-zero-sdk-01"}},
					map[string]any{"key": "panoramic.workflow.id", "value": map[string]any{"stringValue": "zero_sdk.cookbook"}},
					map[string]any{"key": "panoramic.cohort", "value": map[string]any{"stringValue": "control"}},
				},
			}}}},
		}},
	})
	if ep := os.Getenv("OTEL_EXPORTER_OTLP_TRACES_URL"); ep != "" {
		_, _ = http.Post(ep, "application/json", bytes.NewReader(payload))
	}
	fmt.Println(string(payload))
}
