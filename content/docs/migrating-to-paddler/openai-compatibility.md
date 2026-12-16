+++
description = "Run Paddler with OpenAI-style API compatibility service for an easier migration from OpenAI to self-hosted models."
layout = "LayoutDocumentationPage"
title = "Connect an OpenAI client"

[[collection]]
after = "docs/best-practices/how-to-control-response-quality"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

## Enable the compatibility service

When following the [basic cluster guide](docs/starting-out/set-up-a-basic-llm-cluster), use this command in terminal 1 to enable the OpenAI-compatible service from the start:

```bash
paddler balancer --compat-openai-addr 127.0.0.1:8070 \
  --inference-addr 127.0.0.1:8061 \
  --management-addr 127.0.0.1:8060 \
  --web-admin-panel-addr 127.0.0.1:8062
```

If you already started the example cluster, stop the agent and balancer first. Restart the balancer with the command above, then start the agent again. The default in-memory configuration is lost on restart, so [reload the model in the panel](docs/starting-out/using-web-admin-panel). If you use a [state database](docs/starting-out/running-the-balancer-with-state-database), keep your existing database flag.

The compatibility service has its own address to avoid conflicts with the native API. Both services use the same [request buffer](docs/internals/buffered-requests), [chat templates](docs/internals/chat-templates) and agents.

## Connect the client

Set your client's base URL to `http://127.0.0.1:8070/v1` for this example. The cluster determines which model handles requests. The `model` value in a chat request is a label. To serve a different model, [change the cluster configuration](docs/starting-out/model-swapping).

With the [OpenAI Python SDK](https://github.com/openai/openai-python) installed, try the same question you asked in the web admin panel. The SDK expects an API key. Use a placeholder for this local listener.

```python
from openai import OpenAI

client = OpenAI(base_url="http://127.0.0.1:8070/v1", api_key="local")
reply = client.chat.completions.create(
    model="local",
    messages=[{"role": "user", "content": "What is the capital of Poland?"}],
)
print(reply.choices[0].message.content)
```

You should see a reply mentioning Warsaw. To check the service without the SDK, try the [curl example](api/compatibility-services/openai).

## Current status

Paddler implements a subset of the OpenAI API. Check the [endpoint reference](api/compatibility-services/openai) before migrating a client that depends on a particular field.

## Token usage

The examples below show only the relevant fields from the requests and responses.

Both compatibility endpoints report token usage in OpenAI's own format. The numbers come from Paddler's per-kind token counting (see [Read a token stream](docs/starting-out/token-classification-and-usage-count)); the compatibility service simply renames the fields to match OpenAI.

For `/v1/chat/completions`, the response carries a `usage` object:

```
"usage": {
  "prompt_tokens": 318,
  "completion_tokens": 47,
  "total_tokens": 365,
  "prompt_tokens_details": {
    "cached_tokens": 0,
    "audio_tokens": 0
  },
  "completion_tokens_details": {
    "reasoning_tokens": 45
  }
}
```

In non-streaming requests it is always present. In streaming requests it is sent as a final chunk only if you ask for it, using `stream_options`:

```
"stream_options": { "include_usage": true }
```

For `/v1/responses`, the completed response carries a `usage` object with the Responses API field names:

```
"usage": {
  "input_tokens": 318,
  "input_tokens_details": { "cached_tokens": 0 },
  "output_tokens": 47,
  "output_tokens_details": { "reasoning_tokens": 45 },
  "total_tokens": 365
}
```

In both shapes, `completion_tokens` / `output_tokens` count every kind of generated token (content, reasoning, tool-call, and undeterminable), and `reasoning_tokens` is the thinking portion of that. The `cached_tokens` and `audio_tokens` fields are always `0` for now.

## Contributing

Missing a feature? Check the [open compatibility issues](https://github.com/intentee/paddler/issues?q=is%3Aissue%20state%3Aopen%20label%3Acompatibility%20label%3Aopenai) or tell us what your client needs.
