+++
description = "Choose between chat, raw prompts, embeddings and an OpenAI-compatible client."
layout = "LayoutDocumentationPage"
title = "Choose an API"

[[collection]]
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

If you've just run your first model, [send the same prompt from your application](docs/starting-out/generating-tokens-and-embeddings). The balancer keeps the inference address stable as you add agents.

## Choose a request format

- **Chat** — Send [conversation history](api/inference-service/continue-from-conversation-history) for most applications. Paddler formats the messages with the model's chat template. Include earlier turns to continue a conversation.
- **Raw text** — Send a [raw prompt](api/inference-service/continue-from-raw-prompt) if you format the input yourself.
- **Embeddings** — [Enable embeddings](docs/internals/how-to-enable-embeddings) on a separate cluster if you also need chat. Send a [batch of documents](api/inference-service/generate-embedding-batch) to get one vector per document.

Use HTTP for all three formats or [WebSocket](api/inference-service/websocket-endpoint) for token generation. Already using an OpenAI SDK? [Enable the compatibility service](docs/migrating-to-paddler/openai-compatibility).

## Improve the answer

Try the same prompt with different [chat templates, system prompts and inference parameters](docs/best-practices/how-to-control-response-quality). Compare answers on tasks your users actually perform.
