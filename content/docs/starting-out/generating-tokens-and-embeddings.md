+++
description = "Use different endpoints to generate tokens and embeddings through API and take a look at some example payloads. Adjust the maximum time for generating a single token or embedding."
layout = "LayoutDocumentationPage"
title = "Generating tokens and embeddings"

[[collection]]
after = "docs/starting-out/loading-models-and-models-cache"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

Use HTTP to generate tokens or embeddings. You can also [stream tokens over WebSocket](api/inference-service/websocket-endpoint).

## Generating tokens using the "Continue from conversation history" endpoint.

If you followed [the basic cluster guide](docs/starting-out/set-up-a-basic-llm-cluster), leave the balancer and agent running. Open a third terminal and send a request to the inference service:

```bash
curl -N http://127.0.0.1:8061/api/v1/continue_from_conversation_history \
  -H 'Content-Type: application/json' \
  -d '{
    "add_generation_prompt": true,
    "enable_thinking": false,
    "max_tokens": 100,
    "conversation_history": [
      {"role": "user", "content": "What is the capital of Poland?"}
    ]
  }'
```

Paddler applies the model's chat template and streams back one JSON object per line. Look for `ContentToken` values containing parts of the reply and a final `Done` message with token counts. See [the full response format](api/inference-service/continue-from-conversation-history) or [read the stream in JavaScript](api/introduction/streaming-tokens).

You can also inspect the stream with [Bruno](https://www.usebruno.com/):

<Figure 
    alt="Testing the request to generate tokens"
    src="resources/media/generating-tokens-and-embeddings/testing-post-continue-from-conversation-history.avif"
/>

The response presented in Bruno (right side in the screenshot above) shows how tokens in the response are returned as a stream.

## Generating embeddings using "Generate embedding batch"

Paddler also comes with an endpoint to generate embeddings, documented [here](api/inference-service/generate-embedding-batch).

Before you [enable embeddings](docs/internals/how-to-enable-embeddings), be aware that this switches the entire cluster to embeddings only. The previous chat example will stop working until you switch back.

With an embedding model loaded and embeddings enabled, run:

```bash
curl -N http://127.0.0.1:8061/api/v1/generate_embedding_batch \
  -H 'Content-Type: application/json' \
  -d '{
    "input_batch": [
      {"id": "1", "content": "This is how we should keep our company cats happy"}
    ],
    "normalization_method": "L2"
  }'
```

Match each result's `source_document_id` to the `id` you sent. In this example, look for `"1"`. The stream ends with `"Embedding": "Done"`. Here's what the response looks like in Bruno:

<Figure 
    alt="Testing the request to generate embeddings"
    src="resources/media/generating-tokens-and-embeddings/testing-post-generate-embedding-batch.avif"
/>

## Customizing the maximum time for generating a single token or embedding

You can change the maximum time of generating a single token or embedding before the generation process times out.

By default, this time is set to 30000 milliseconds (30 seconds). This value can be customized when running the balancer with the `--inference-item-timeout` flag (the value should be provided in milliseconds).

## Generating tokens when embeddings are enabled

While a cluster has embeddings generation enabled, it cannot generate inference tokens at the same time.

If you send a token generation request to the inference service's token-generation endpoints or to the OpenAI compatibility endpoints, you will receive a `501 Not Implemented` error with a message stating that token generation is disabled. The Prompt section of the web admin panel also shows a similar notice instead of accepting a prompt.

<Figure 
    alt="A notice that token generation is disabled in the Prompt section in the web admin panel"
    src="resources/media/generating-tokens-and-embeddings/prompt-section-disabled-tokens-notice.avif"
/>

This is by design: Paddler treats agents in a cluster as single-purpose, so a cluster set to enable embeddings will not generate tokens.

## Token classification and usage

As Paddler generates a response, it classifies each token it produces by kind (content, reasoning, tool call, or undeterminable) and counts the tokens per kind. See [Token classification and usage count](docs/starting-out/token-classification-and-usage-count) for the details.
