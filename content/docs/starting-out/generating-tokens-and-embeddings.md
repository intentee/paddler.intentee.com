+++
description = "Send a chat prompt with curl, read streamed tokens and try an embedding batch."
layout = "LayoutDocumentationPage"
title = "Send your first request"

[[collection]]
after = "docs/paddler-in-your-project/for-product-teams"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

Use HTTP to generate tokens or embeddings. You can also [stream tokens over WebSocket](api/inference-service/websocket-endpoint).

## Send a chat message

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
    width="1591" height="952"
/>

The response presented in Bruno (right side in the screenshot above) shows how tokens in the response are returned as a stream.

## Send a batch of documents

Use the [embedding endpoint](api/inference-service/generate-embedding-batch) to turn documents into vectors.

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
    width="1591" height="953"
/>

## Set a timeout

The balancer waits up to 30 seconds for each token or embedding. Set `--inference-item-timeout` in milliseconds to change that limit. The [queue timeout](docs/internals/buffered-requests) controls how long a request can wait before processing begins.

## Generating tokens when embeddings are enabled

While a cluster has embeddings generation enabled, it cannot generate inference tokens at the same time.

If you send a token generation request to the inference service's token-generation endpoints or to the OpenAI compatibility endpoints, you will receive a `501 Not Implemented` error with a message stating that token generation is disabled. The Prompt section of the web admin panel also shows a similar notice instead of accepting a prompt.

<Figure 
    alt="A notice that token generation is disabled in the Prompt section in the web admin panel"
    src="resources/media/generating-tokens-and-embeddings/prompt-section-disabled-tokens-notice.avif"
    width="2168" height="408"
/>

To serve both workloads at the same time, run separate clusters.

## Token classification and usage

As Paddler generates a response, it classifies each token it produces by kind (content, reasoning, tool call, or undeterminable) and counts the tokens per kind. See [Read a token stream](docs/starting-out/token-classification-and-usage-count) for the details.
