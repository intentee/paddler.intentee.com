+++
description = "GET /api/v1/balancer_desired_state - Get the desired state you want the balancer to be in."
layout = "LayoutDocumentationPage"
title = "Get balancer desired state"

[[collection]]
after = "api/management-service/get-balancer-applicable-state"
name = "api_pages"
parent = "api/management-service/index"
+++

Read the settings requested for the cluster. Save this response before changing models. You can [send it back](api/management-service/put-balancer-desired-state) to restore those settings. To see which model each agent has loaded, [list the agents](api/management-service/get-agents).

## Endpoint

```
Method: GET
Path: /api/v1/balancer_desired_state
```

## Response

Example response if you're using a model from Hugging Face:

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
      "filename": "Qwen3.5-0.8B-Q4_K_M.gguf",
      "repo_id": "unsloth/Qwen3.5-0.8B-GGUF",
      "revision": "main"
    }
  },
  "multimodal_projection": {
    "HuggingFace": {
      "filename": "mmproj-F16.gguf",
      "repo_id": "unsloth/Qwen3.5-0.8B-GGUF",
      "revision": "main"
    }
  },
  "use_chat_template_override": false
}
```

The `model` field can also be `{ "Url": { "url": "..." } }`, `{ "LocalToAgent": "/path/to/model.gguf" }`, or `"None"` — see [Put balancer desired state](api/management-service/put-balancer-desired-state) for details.
