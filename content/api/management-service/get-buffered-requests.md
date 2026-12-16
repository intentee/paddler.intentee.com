+++
description = "GET /api/v1/buffered_requests - Get the number of requests currently being buffered."
layout = "LayoutDocumentationPage"
title = "Get queue depth"

[[collection]]
after = "api/management-service/get-balancer-desired-state"
name = "api_pages"
parent = "api/management-service/index"
+++

Read the number of requests waiting for a slot. To follow changes, [subscribe to queue updates](api/management-service/get-buffered-requests-stream).

## Endpoint

```
Method: GET
Path: /api/v1/buffered_requests
```

## Response

```JSON
{
  "buffered_requests_current": 10
}
```
