+++
description = "Plan access to the inference service, management service, web admin panel and agents."
layout = "LayoutDocumentationPage"
title = "Plan your deployment"

[[collection]]
name = "documentation_pages"
parent = "docs/paddler-in-your-project/index"
+++

Run the balancer where both your application and your agents can reach it. Run an agent on each machine that will serve the model. Both roles use the same Paddler binary.

## Balancer

### Inference service

Applications send prompts or embedding batches to port `8061` by default. Give clients this address. For an OpenAI-compatible client, [enable a separate listener](docs/migrating-to-paddler/openai-compatibility).

### Management service

Agents connect to port `8060` by default. The same service lets administrators change the model and inspect the cluster. Keep it on a trusted network and restrict access to agents, administrators and monitoring tools. These examples use plain HTTP and WebSocket. Provide access controls and encrypted transport when traffic crosses an untrusted network.

### Web admin panel

The optional panel uses port `8062` in our examples. The browser needs access to management for configuration and to inference for test prompts. It gets agent status from the balancer.

## Agents

Each agent opens an outbound WebSocket connection to the management service. It needs access to its [model files](docs/starting-out/loading-models-and-models-cache). Applications never need to contact an agent directly.

Start with one agent per machine and [test four slots](docs/best-practices/how-to-handle-the-load). The slots share a model and its context. Two agents on one machine each load their own copy and may compete for memory or the same download lock.

Try [two agents locally](docs/starting-out/multi-agent-fleet) or [deploy them on separate machines](docs/starting-out/going-beyond-a-single-device).

## CPU and GPU agents

The default `n_gpu_layers` value is `0`, so even a GPU build starts with CPU inference. To offload work, [build for the GPU](docs/introduction/installation) and increase [`n_gpu_layers`](docs/starting-out/inference-parameters) in the model settings.

The balancer sends the same requested settings to every agent. Actual offload depends on each machine's build, hardware and available memory. Check model loading and performance on each machine. If two groups need different settings, use separate clusters.
