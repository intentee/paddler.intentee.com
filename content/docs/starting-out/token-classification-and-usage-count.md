+++
description = "Learn how Paddler classifies the tokens it generates by kind and counts them, then reports this per-kind token usage in its API responses."
layout = "LayoutDocumentationPage"
title = "Read a token stream"

[[collection]]
after = "docs/starting-out/generating-tokens-and-embeddings"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

[Read the native token stream](api/introduction/streaming-tokens) one line at a time. Show `ContentToken` values in your chat interface. When you receive `Done`, use its `usage` field to see how many tokens went into the prompt and each part of the reply.

## Token kinds

Paddler classifies each generated token into one of four kinds:

- **content**: the model's actual answer.
- **reasoning**: the model's internal thinking (the content of a thinking model's reasoning block).
- **tool call**: the tokens that make up a tool (function) call.
- **undeterminable**: tokens that could not be classified into any of the kinds above.

## Where to find token usage

The final `Done` message reports token counts. This excerpt shows just the `usage` field:

```
"usage": {
  "prompt_tokens": 318,
  "cached_prompt_tokens": 0,
  "input_image_tokens": 0,
  "input_audio_tokens": 0,
  "content_tokens": 2,
  "reasoning_tokens": 45,
  "tool_call_tokens": 40,
  "undeterminable_tokens": 0
}
```

The four counts named after the kinds, `content_tokens`, `reasoning_tokens`, `tool_call_tokens`, and `undeterminable_tokens`, tell you how many generated tokens fell into each kind. `prompt_tokens` is the size of your input, so it stands apart from the kinds. And for a request with an image, `input_image_tokens` holds the number of tokens that image occupied in the prompt. Note it is tracked separately from `prompt_tokens`.

Of the remaining fields, two are currently always zero and reserved for future use: `cached_prompt_tokens` and `input_audio_tokens`.

You will find the full response, including this `Done` event, documented with each endpoint, for example [Continue from conversation history](api/inference-service/continue-from-conversation-history). The OpenAI-compatible endpoints report the same counts under OpenAI's own field names (see [OpenAI compatibility](docs/migrating-to-paddler/openai-compatibility)).
