+++
description = "Customize inference parameters to control how the model generates responses. Adjust temperature, penalties, and other parameters via the web admin panel or API."
layout = "LayoutDocumentationPage"
title = "Inference parameters"

[[collection]]
after = "docs/reference/command-line"
name = "documentation_pages"
parent = "docs/reference/index"
+++

Start with the model author's recommended settings. Change one value at a time and compare replies to the same prompt.

## Available parameters

The defaults below describe a fresh Paddler v4.1.0 cluster. When you [update the desired state](api/management-service/put-balancer-desired-state), include every field in `inference_parameters`. Keep the existing values for settings you want to preserve.

### context_size

Unsigned integer, default `8192`. The context window in tokens. Longer conversations need more memory.

### embedding_batch_size

Positive integer, default `256`. Maximum documents per embedding chunk. Larger batches use more memory.

### enable_embeddings

Boolean, default `false`. Set to `true` for [embeddings](docs/internals/how-to-enable-embeddings). This changes the whole cluster from chat to embeddings.

### image_resize_to_fit

Positive integer, default `1024`. Maximum image dimension in pixels. Smaller images take less time and memory to process.

### k_cache_dtype

String, default `Q8_0`. Precision of cached attention keys. Choose `F32`, `F16`, `BF16`, `Q8_0`, `Q4_0`, `Q4_1`, `IQ4_NL`, `Q5_0` or `Q5_1`. Lower precision saves memory and can affect quality. Check support on your backend.

### min_p

Number, default `0.05`. Minimum probability relative to the most likely token. Increase it to filter out less likely choices.

### n_batch

Unsigned integer, default `2048`. How many prompt tokens to process together. Reduce this if prompt evaluation needs too much memory.

### n_gpu_layers

Integer, default `0`. Use `0` for CPU inference. With a GPU build, increase this to offload layers. Use `-1` for all layers or set a value at least as large as the model's layer count.

### penalty_frequency

Number, default `0.0`. Increase to penalize tokens in proportion to how often they occurred.

### penalty_last_n

Integer, default `-1`. Number of recent tokens to check for repetition. Use `-1` for the full context or `0` to disable the check.

### penalty_presence

Number, default `0.8`. Increase to discourage reusing tokens that already appeared, regardless of frequency.

### penalty_repeat

Number, default `1.1`. Increase to discourage repetition. Use `1` to disable this penalty.

### pooling_type

String, default `Last`. Choose how to combine token representations for embeddings. Values are `Unspecified`, `None`, `Mean`, `Cls`, `Last` and `Rank`. Use the pooling method recommended for your model.

### temperature

Number, default `0.8`. Lower values favor likely tokens. Use `0` for greedy selection.

### top_k

Integer, default `80`. Limit sampling to the most likely K tokens. Lower values narrow the choices.

### top_p

Number, default `0.8`. Keep the most likely tokens until their cumulative probability reaches this threshold. Lower values narrow the choices.

### v_cache_dtype

String, default `Q8_0`. Precision of cached attention values. Uses the same options as `k_cache_dtype`.

## Setting parameters in the web admin panel

You can customize inference parameters in [the "Model" section of the web admin panel](docs/starting-out/using-web-admin-panel).
Below the chat template settings, you will see each parameter's name and an editable input next to it. Adjust them as needed and click "Apply changes" to save.

<Figure 
    alt="Customizing inference parameters in Paddler"
    src="resources/media/how-to-control-response-quality/paddler-model-inference-parameters-customization.avif"
    width="1250" height="1544"
/>

## Setting parameters through the API

To set inference parameters through the API, adjust them in the [PUT request to change the balancer's desired state](api/management-service/put-balancer-desired-state). Here is an example payload:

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
  "multimodal_projection": "None",
  "use_chat_template_override": false
}
```

## Finding the right values

The default parameters provide a reasonable starting point, but experimenting with different values is worth the effort. The optimal settings depend on your specific model and use case.

Additionally, notice that the models' authors often provide the specific values. For example, the unsloth/Qwen3.6-35B-A3B-GGUF model's card on Hugging Face includes a section with recommended inference parameters. When loading a new model, it is worth checking the model card for any such recommendations.

<Figure 
    alt="Model's parameter recommendations, source: unsloth/Qwen3.6-35B-A3B-GGUF page on Hugging Face"
    src="resources/media/how-to-control-response-quality/qwen-3_6-35b-parameters-recommendations.avif"
    width="1662" height="1592"
/>
