+++
description = "GET /api/v1/buffered_requests/stream - Get the number of requests currently being buffered in a form of a stream of server sent events (SSE)."
layout = "LayoutDocumentationPage"
title = "Stream queue depth"

[[collection]]
after = "api/management-service/get-buffered-requests"
name = "api_pages"
parent = "api/management-service/index"
+++

Each time the queue length changes, the service sends the current count in `buffered_requests_current` as a [server-sent event](https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events). For a single snapshot, use [Get queue depth](api/management-service/get-buffered-requests).

## Endpoint

```
Method: GET
Path: /api/v1/buffered_requests/stream
```

## Response

Each event is a JSON object with the number of requests currently being buffered, for example:

```JSON
{
  "buffered_requests_current": 10
}
```
