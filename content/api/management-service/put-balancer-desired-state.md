+++
description = "PUT /api/v1/balancer_desired_state - Apply the desired state you want the balancer to be in."
layout = "LayoutDocumentationPage"
title = "Update desired state"

[[collection]]
after = "api/management-service/get-model-metadata"
name = "api_pages"
parent = "api/management-service/index"
+++

Replace the cluster configuration. Send the complete [desired state](api/management-service/get-balancer-desired-state) with `model`, `multimodal_projection`, `use_chat_template_override` and all [inference parameters](docs/starting-out/inference-parameters). Set `chat_template_override` to `null` when using the model's template.

## Endpoint

```
Method: PUT
Path: /api/v1/balancer_desired_state
```

## Payload

```JSON
{
  "chat_template_override": null,
  "inference_parameters": {
    "context_size": 8192,
    "embedding_batch_size": 256,
    "enable_embeddings": false,
    "image_resize_to_fit": 1024,
    "k_cache_dtype": "Q8_0",
    "min_p": 0.05,
    "n_batch": 2048,
    "n_gpu_layers": 0,
    "penalty_frequency": 0.0,
    "penalty_last_n": -1,
    "penalty_presence": 0.8,
    "penalty_repeat": 1.1,
    "pooling_type": "Last",
    "temperature": 0.8,
    "top_k": 80,
    "top_p": 0.8,
    "v_cache_dtype": "Q8_0"      
  },
  "model": {
    "HuggingFace": {
      "filename": "Qwen3-0.6B-Q8_0.gguf",
      "repo_id": "Qwen/Qwen3-0.6B-GGUF",
      "revision": "main"
    }
  },
  "multimodal_projection": "None",
  "use_chat_template_override": false
}
```

### Model sources

The `model` (and `multimodal_projection`) field selects where the model comes from. The example above uses Hugging Face; the following fragments show how to replace just the `model` field in the full payload above.

```
"model": { "Url": { "url": "https://example.com/models/my-model.gguf" } }
```

```
"model": { "LocalToAgent": "/path/to/your/model.gguf" }
```

```
"model": "None"
```

A `Url` model is downloaded over `http(s)` — a direct link to the `.gguf` file that the agent can reach (including a server on your local network); a `LocalToAgent` path is read from the agent's own filesystem; `"None"` leaves no model loaded.

## Response

`204 No Content` means the balancer accepted the desired state. The agents may still be loading the model. [Check each agent](api/management-service/get-agents) for `state_application_status`, `model_path` and `issues` before sending requests.

[Verify the model](docs/troubleshooting/readiness) before resuming application traffic.
