+++
description = "To generate embeddings, enable them in the web admin panel or through the API."
layout = "LayoutDocumentationPage"
title = "Generate embeddings"

[[collection]]
after = "docs/starting-out/token-classification-and-usage-count"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

Enabling embeddings disables token generation for the entire cluster. If you're serving chat requests, use a separate cluster for embeddings or switch modes when you’re ready to stop serving chat.

## Choose an embedding model

For the local example, open **Model** and set **Base Model URI** to `https://huggingface.co/Qwen/Qwen3-Embedding-0.6B-GGUF/blob/main/Qwen3-Embedding-0.6B-Q8_0.gguf`. Choose `Last` pooling for this model. Pooling selects how to turn token representations into one vector per document.

## Enabling embeddings in the web admin panel

In the "Model" section, check the `enable_embeddings` checkbox at the bottom of the inference parameters list. You can also select the pooling type from the dropdown. Next, apply your changes.

<Figure
    loading="eager"
    alt="Enabling embeddings and selecting a pooling type in the Model section"
    src="resources/media/how-to-enable-embeddings/enable-embeddings-web.avif"
    width="1254" height="1640"
    display_width="512"
/>

## Enable embeddings through the API

`enable_embeddings` should be set to `true` in the [PUT request to change the balancer's desired state](api/management-service/put-balancer-desired-state). 

Set `pooling_type` to `"Last"` in `inference_parameters`. Replace the value of `model` in the same request with this object.

```json
{
  "HuggingFace": {
    "repo_id": "Qwen/Qwen3-Embedding-0.6B-GGUF",
    "filename": "Qwen3-Embedding-0.6B-Q8_0.gguf",
    "revision": "main"
  }
}
```

Send the full configuration and wait for the new model to load before sending a batch.

## Check the result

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

Look for `source_document_id` equal to `"1"`, a nonempty array of numbers in `embedding` and a final `"Embedding": "Done"`. With `L2` normalization the vector's length (Euclidean norm) should be close to one. See the [complete response structure](api/inference-service/generate-embedding-batch).

## Mixing embedding and generation requests

The setting applies to every agent connected to the balancer. Adding more agents to the same cluster won't let you serve both kinds of requests at once.

While embeddings are enabled, HTTP token generation requests return `501 Not Implemented`.

## Return to chat

In **Model**, select your previous chat model and its template, clear `enable_embeddings` and apply the changes. You can also [restore the previous desired state](api/management-service/put-balancer-desired-state) if you saved it. Wait for the agents to load the chat model and [send a test prompt](docs/starting-out/generating-tokens-and-embeddings).
