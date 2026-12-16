+++
description = "GET /api/v1/balancer_applicable_state - Get the resolved state the balancer instructs the agents to apply."
layout = "LayoutDocumentationPage"
title = "Get balancer applicable state"

[[collection]]
after = "api/management-service/get-agents-stream"
name = "api_pages"
parent = "api/management-service/index"
+++

The **applicable state** is the configuration the balancer sends to agents. Check [agent status](api/management-service/get-agents) to see whether they have applied it.

The balancer resolves the [desired state's](api/management-service/get-balancer-desired-state) `use_chat_template_override` flag. When enabled, `chat_template_override` contains your template. Otherwise it is `null` and the model supplies the template. The flag itself is omitted. The model, multimodal projection and inference parameters stay the same.

## Endpoint

```
Method: GET
Path: /api/v1/balancer_applicable_state
```

## Response

If no state has been set yet, the response is `null`. Otherwise it returns the applicable state:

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
  "multimodal_projection": "None"
}
```
