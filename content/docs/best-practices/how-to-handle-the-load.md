+++
description = "Take advantage of Paddler features that let you handle the traffic correctly: set up the optimal number of slots, customize the maximum number of requests that can be buffered, and adjust the maximum time each request can stay in the buffer before it times out."
layout = "LayoutDocumentationPage"
title = "How to handle the load"

[[collection]]
after = "docs/best-practices/how-to-control-response-quality"
name = "documentation_pages"
parent = "docs/best-practices/index"
+++

## Setting the appropriate number of slots

Start with one agent per device and try four slots. Each slot can handle one request at a time.

1. Send a mix of prompts and response lengths typical of your application. Increase the number of simultaneous clients, keeping the model and hardware fixed.
2. Measure time to first token and total response time. Compare busy slots (`paddler_slots_processing`) with total slots (`paddler_slots_total`) and watch queue depth (`paddler_requests_buffered`). See [Reporting metrics](docs/starting-out/reporting-metrics).
3. Repeat with eight slots if your hardware has enough memory. Keep the setting that serves the most requests within your latency target.

If all slots stay busy and the queue keeps growing, more buffer space will only let more requests wait. Add capacity or reduce the rate of incoming requests.

## Buffering requests

There are two things about the buffer you can customize:

- The maximum number of requests that can be buffered `--max-buffered-requests` (default value is 30 requests)
- The maximum time the requests can spend in the buffer `--buffered-request-timeout` (default value is 10,000 milliseconds)

Paddler starts with some default values, but you can customize both of these numbers when starting the balancer.

### Customizing the buffer

A full queue causes a `503 Service Unavailable` error. For short bursts, try increasing the limit and check whether the queue drains fast enough:

```bash
paddler balancer --inference-addr 127.0.0.1:8061 --management-addr 127.0.0.1:8060 --max-buffered-requests 100
```

A request that waits too long causes a `504 Gateway Timeout` error. If your application can tolerate a longer wait, set the timeout in milliseconds. This example allows 30 seconds in the queue:

```bash
paddler balancer --inference-addr 127.0.0.1:8061 --management-addr 127.0.0.1:8060 --buffered-request-timeout 30000
```

### Handling the load when generating embeddings

Requests that generate embeddings are also load-balanced and buffered by Paddler. 

Benchmark the batch sizes and document lengths your application sends. Check whether requests are timing out in the queue or during processing before adjusting [the two timeouts](docs/internals/buffered-requests).
