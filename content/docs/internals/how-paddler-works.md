+++
description = "Follow a prompt through the balancer, agent and shared llama.cpp context."
layout = "LayoutDocumentationPage"
title = "From prompt to response"

[[collection]]
name = "documentation_pages"
parent = "docs/internals/index"
+++

Let's follow a single prompt, from the moment your application sends it to the last token of the answer.

## Paddler components

The **balancer** exposes two services. Your application talks to the inference service. Agents connect to the management service, which also lets you choose a model and monitor the cluster. You can enable the [web admin panel](docs/starting-out/using-web-admin-panel) to do this in your browser.

An **agent** runs the model with llama.cpp. One agent can handle several requests at once.

## The flow

<Figure
    loading="eager"
    alt="How Paddler works"
    src="resources/media/how-paddler-works/how-paddler-works.avif"
    width="2824" height="1872"
/>

### Registering agents

Each agent opens a WebSocket connection to the management service. The balancer sends it the model configuration. Once the model is loaded, the agent can serve requests.

### Distributing requests to agents

Your application sends a prompt to the inference service. The balancer looks for an agent with a free slot and forwards the request over the existing connection. If every slot is busy, the request can [wait in the queue](docs/internals/buffered-requests).

### Processing the request

A slot handles one request at a time. With `--slots 4`, one agent can process four requests concurrently. All four share the model and its llama.cpp context.

The agent uses **continuous batching**. At each step, the scheduler combines work from active slots in one forward pass through the model. One slot might still be reading a prompt while another is generating a reply. A separate sequence ID keeps each request's tokens together.

### Sending the response back

The agent sends tokens back to the balancer, which streams them to your application. When the request finishes, its slot becomes available again. See [how to read the stream](api/introduction/streaming-tokens) or [watch the slots on two agents](docs/starting-out/multi-agent-fleet).
