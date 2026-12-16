+++
description = "Choose the number of concurrent requests and tune the queue for your workload."
layout = "LayoutDocumentationPage"
title = "Handle more requests"

[[collection]]
after = "docs/starting-out/reporting-metrics"
name = "documentation_pages"
parent = "docs/paddler-in-your-project/index"
+++

## Setting the appropriate number of slots

Start with one agent per device and try four slots. Each slot can handle one request at a time.

1. Send a mix of prompts and response lengths typical of your application. Increase the number of simultaneous clients, keeping the model and hardware fixed.
2. Measure time to first token and total response time. Compare busy slots (`paddler_slots_processing`) with total slots (`paddler_slots_total`) and watch queue depth (`paddler_requests_buffered`). See [Monitor capacity](docs/starting-out/reporting-metrics).
3. Repeat with eight slots if your hardware has enough memory. Keep the setting that serves the most requests within your latency target.

If all slots stay busy and the queue keeps growing, more buffer space will only let more requests wait. Add capacity or reduce the rate of incoming requests.

## Tune the queue

Add these options to your existing balancer command. Preserve your network addresses, panel and storage flags. [Save your settings](docs/starting-out/running-the-balancer-with-state-database) before restarting.

- **Queue full (503)** — The default limit is 30 requests. For short bursts, try `--max-buffered-requests 100` and check how quickly the queue drains.
- **Wait expired (504)** — Requests wait up to 10 seconds for a slot by default. If your application can tolerate a 30-second wait, try `--buffered-request-timeout 30000`. This value is in milliseconds.

### Handling the load when generating embeddings

Requests that generate embeddings are also load-balanced and buffered by Paddler. 

Benchmark the batch sizes and document lengths your application sends. Check whether requests are timing out in the queue or during processing before adjusting [the two timeouts](docs/internals/buffered-requests).
