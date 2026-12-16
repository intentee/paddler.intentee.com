+++
description = "POST /api/v1/generate_embedding_batch - Generate batches of embeddings for a given content."
layout = "LayoutDocumentationPage"
title = "Generate embedding batch"

[[collection]]
after = "api/inference-service/continue-from-raw-prompt"
name = "api_pages"
parent = "api/inference-service/index"
+++

[Enable embeddings](docs/internals/how-to-enable-embeddings) before sending a batch. This disables token generation across the cluster.

Give each document a unique `id`. Paddler splits the batch into chunks based on the agent count and the configured `embedding_batch_size` and distributes the work across available agents. Results can arrive out of order. Match each `source_document_id` to the original document's `id`.

Embedding requests use the same [request buffer](docs/internals/buffered-requests) as token generation. Monitor queue depth and timeouts when testing larger batches.

## Endpoint

```
Method: POST
Path: /api/v1/generate_embedding_batch
```

## Payload

```JSON
{
  "input_batch": [
    {
      "id": "1",
      "content": "This is how we should keep our company cats happy"
    }
  ],
  "normalization_method": "L2"
}
```

### Parameters

#### `input_batch`

An array of objects, each containing an ID and content for which the embedding should be generated.

The ID will let you later match each generated embedding with its original content.


#### `normalization_method` 

This is how Paddler normalizes the generated embedding before it's sent back to you. Possible values are:
- `"L2"`
- `"None"`
- `{ "RmsNorm": { "epsilon": 0.001 } }`

## Response

### Success

The example vector is shortened to two values for readability.

```JSON
{
  "Response": {
    "generated_by": "agent-1",
    "request_id": "123456",
    "response": {
      "Embedding": {
        "Embedding": {
          "embedding": [
            0.007884996,
            -0.030835055
          ],
          "normalization_method": "L2",
          "pooling_type": "Last",
          "source_document_id": "1"
        }
      }
    }
  }
}
```

The last token that ends the stream is:

```JSON
{
  "Response": {
    "generated_by": null,
    "request_id": "123456",
    "response": {
      "Embedding": "Done"
    }
  }
}
```

### Error

You need to have the `enable_embeddings` option enabled when sending the request. If not enabled, you will get the [501 error (Not Implemented)](https://http.cat/status/501).
