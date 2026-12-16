+++
description = "Diagnose failed requests, timeouts, full queues and incomplete token streams."
layout = "LayoutDocumentationPage"
title = "Failed or incomplete requests"

[[collection]]
after = "docs/troubleshooting/readiness"
name = "documentation_pages"
parent = "docs/troubleshooting/index"
+++

Check the HTTP status first. For a native token stream, also inspect each JSON message until you receive `Done`. A stream can start successfully and still return an `Error` message.

## The request fails immediately

- **400** — Check required fields and combinations. For instance, set `enable_thinking` to `false` when you [use a grammar](docs/starting-out/using-grammars).
- **501** — Check whether the cluster serves chat or [embeddings](docs/internals/how-to-enable-embeddings). Choose the matching endpoint or change the cluster mode and wait for the model to load.

## Requests wait or time out

Look at the error description alongside the code.

- **503, Buffered requests overflow** — The queue is full. Reduce concurrency, check the [busy slots and queue depth](docs/starting-out/reporting-metrics) and retry a single request.
- **504, Waiting for available slot timed out** — The request waited too long in the queue. [Check readiness](docs/troubleshooting/readiness) and capacity before changing `--buffered-request-timeout`.
- **504 while waiting for the next token** — Processing has started. Try a short prompt and check the agent's workload. Adjust `--inference-item-timeout` if the workload needs a longer interval between results.

If the queue keeps growing under normal load, [test additional capacity](docs/best-practices/how-to-handle-the-load).

## The reply stops halfway

Keep any partial text marked as incomplete. Record the request ID and error description when available. Check the agent connection and logs. A connection that closes before `Done` also leaves the reply incomplete. [Read the stream line by line](api/introduction/streaming-tokens) and retry only when repeating the request is safe. Never execute a partial tool call.
