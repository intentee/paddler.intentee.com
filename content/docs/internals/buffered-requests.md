+++
description = "Customize the core parameters of Paddler's request buffer: the maximum number of requests the buffer can process at a given moment and the maximum time each request can stay in the buffer. Use the request buffer feature with autoscaling groups to dynamically spin up new instances when needed or scale from zero hosts to save infrastructure costs."
layout = "LayoutDocumentationPage"
title = "Buffered requests"

[[collection]]
after = "docs/internals/how-paddler-works"
name = "documentation_pages"
parent = "docs/internals/index"
+++

If there are no available slots in agents, Paddler will buffer the incoming requests. There are two key aspects to buffering you can customize: 
- The maximum number of requests that can be buffered `--max-buffered-requests`
- The maximum time the requests can spend in the buffer `--buffered-request-timeout` 

You can customize both when setting up the balancer on your server.

## Video version

<iframe height="315" src="https://www.youtube.com/embed/aJqPd5qSQ9c?si=D1yzk7L6cSIKWNbr" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

## The maximum number of buffered requests

If the maximum number of buffered requests is reached, the balancer will start rejecting new requests with the 503 error ([Service Unavailable](https://http.cat/status/503)). The default value is 30, but you can change it by passing the `--max-buffered-requests` flag when starting the balancer. For example, to set the maximum number of buffered requests to 100, run:

```bash
paddler balancer --inference-addr 127.0.0.1:8061 --management-addr 127.0.0.1:8060 --max-buffered-requests 100
```

## The maximum time a request can stay in the buffer

This time is the maximum time a request can stay in the buffer before it times out with the 504 error ([Gateway Timeout](https://http.cat/status/504)). The value is provided in milliseconds. The default is 10000 (10 seconds), but you can change it by passing the `--buffered-request-timeout` flag when starting the balancer. For example, to set the maximum time a request can stay in the buffer to 30 seconds, run:

```bash
paddler balancer --inference-addr 127.0.0.1:8061 --management-addr 127.0.0.1:8060 --buffered-request-timeout 30000
```

The buffer timeout only limits how long the request waits for a slot. Once processing starts, `--inference-item-timeout` limits the wait for each token or embedding (30 seconds by default). A response can take longer than either timeout in total.

## Buffering requests when generating embeddings

Requests that generate embeddings are also load-balanced and buffered by Paddler. 

Test with representative batch sizes and document lengths before [adjusting the queue limits](docs/best-practices/how-to-handle-the-load).

## Buffering requests and autoscaling groups

If your autoscaler starts a new server, the balancer can queue requests while the agent starts and loads the model. This can be useful when scaling from zero, for example in a staging environment.

Measure how long it takes to bring an agent online, including any model download. If that takes longer than the queue timeout, the first requests can expire. Keep an agent ready if your clients can't wait that long.
