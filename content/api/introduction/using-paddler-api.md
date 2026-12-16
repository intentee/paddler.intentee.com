+++
id = "api-initial-page"
description = "Find inference, management and OpenAI-compatible endpoints and their addresses."
layout = "LayoutDocumentationPage"
title = "Paddler API overview"

[[collection]]
name = "api_pages"
parent = "api/introduction/index"
+++

Your application sends prompts to the **inference service**. Use the **management service** to configure your cluster. The examples below use Paddler's default local addresses.

- **Inference** (`http://127.0.0.1:8061`). Send [chat messages](api/inference-service/continue-from-conversation-history) or [raw prompts](api/inference-service/continue-from-raw-prompt) over HTTP or [WebSocket](api/inference-service/websocket-endpoint). Use HTTP for [embedding batches](api/inference-service/generate-embedding-batch).
- **Management** (`http://127.0.0.1:8060`). Use HTTP to [list agents](api/management-service/get-agents), read model metadata or [update the desired state](api/management-service/put-balancer-desired-state). The management WebSocket is reserved for agents.
- **OpenAI compatibility** (optional). Enable a separate address with `--compat-openai-addr` to use [OpenAI-style endpoints](api/compatibility-services/openai).

If you're just getting started, [set up a cluster and load a model](docs/starting-out/set-up-a-basic-llm-cluster), then [read your first token stream](api/introduction/streaming-tokens).
