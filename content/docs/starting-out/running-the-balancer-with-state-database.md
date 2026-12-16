+++
description = "Persist balancer configuration across restarts using a file-based state database instead of the default in-memory storage."
layout = "LayoutDocumentationPage"
title = "Keep settings across restarts"

[[collection]]
after = "docs/starting-out/model-swapping"
name = "documentation_pages"
parent = "docs/paddler-in-your-project/index"
+++

The balancer's **desired state** includes the selected model, inference parameters and any custom chat template. You can set it in the web admin panel or [through the API](api/management-service/put-balancer-desired-state). Choose where to store it when you start the balancer.

## In-memory storage

By default, the balancer keeps its state in memory. This means:

- On startup, you get the default configuration (default inference parameters, no model, no custom chat template)
- When you shut down Paddler, you lose the state
- The next startup returns to the default configuration

## File storage

To keep your current settings, save the [desired state](api/management-service/get-balancer-desired-state) before stopping the balancer. Put that JSON object under `balancer_desired_state` in a file with `version` set to `"1"`.

An example file looks like this:

```JSON
{
  "balancer_desired_state": {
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
  },
  "version": "1"
}
```

Add `--state-database file:///path/to/your/file.json` to your existing balancer command, using an absolute path. Keep your other flags, including any network addresses and the web admin panel. For the [local example](docs/starting-out/set-up-a-basic-llm-cluster), restart with this command after saving the file.

```bash
paddler balancer --inference-addr 127.0.0.1:8061 \
  --management-addr 127.0.0.1:8060 \
  --web-admin-panel-addr 127.0.0.1:8062 \
  --state-database file:///path/to/your/file.json
```

This file will get updated each time you change the desired balancer state (either via the web admin panel or the API). This doesn't work in the other direction, though, meaning that manual changes to the file are not observed by the balancer and will not modify its desired state.

<Note>
    Currently, we only have file and memory drivers. If you need another driver, like an SQL one, feel free to let us know by submitting an issue or a PR.
</Note>

## Creating the state database file at balancer startup

If the file doesn't exist, the balancer creates it with the default settings. Make sure the parent directory exists and is writable. After choosing a model, restart with the same flag and [check the agents](docs/troubleshooting/readiness).
