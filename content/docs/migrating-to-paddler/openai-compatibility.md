+++
description = "Run Paddler with OpenAI-style API compatibility service for an easier migration from OpenAI to self-hosted models."
layout = "LayoutDocumentationPage"
title = "OpenAI compatibility"

[[collection]]
name = "documentation_pages"
parent = "docs/migrating-to-paddler/index"
+++

## How to use OpenAI-style API?

When following the [basic cluster guide](docs/starting-out/set-up-a-basic-llm-cluster), use this command in terminal 1 to enable the OpenAI-compatible service from the start:

```bash
paddler balancer --compat-openai-addr 127.0.0.1:8070 \
  --inference-addr 127.0.0.1:8061 \
  --management-addr 127.0.0.1:8060 \
  --web-admin-panel-addr 127.0.0.1:8062
```

If you already started the example cluster, stop the agent and balancer first. Restart the balancer with the command above, then start the agent again. The default in-memory configuration is lost on restart, so [reload the model in the panel](docs/starting-out/using-web-admin-panel). If you use a [state database](docs/starting-out/running-the-balancer-with-state-database), keep your existing database flag.

The compatibility service has its own address to avoid conflicts with the native API. Both services use the same [request buffer](docs/internals/buffered-requests), [chat templates](docs/internals/chat-templates) and agents.

## How does it work?

Internally, all those compatibility endpoints do is map the request parameters and responses back and 
forth between the OpenAI-style API and Paddler's internal API, so you do not need any additional configuration in your
setup.

For example, if you used `--compat-openai-addr 127.0.0.1:8070`, you can find their completions endpoint at:
`http://127.0.0.1:8070/v1/chat/completions` and the responses endpoint at `http://127.0.0.1:8070/v1/responses`.

## Current status

Maintaining compatibility with OpenAI's API is a perpetually ongoing task because we need to keep up with 
their updates and changes. 

Luckily, they do not update their API very often, but still, this is something to keep in mind.

<table>
    <thead>
        <tr>
            <th>Endpoint</th>
            <th>Supported parameters</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>
                <a 
                    href="https://developers.openai.com/api/reference/resources/chat/subresources/completions/methods/create"
                    target="_blank"
                ><code>/v1/chat/completions</code></a>
            </td>
            <td>
                <ul>
                    <li><code>max_completion_tokens</code></li>
                    <li><code>messages</code></li>
                    <li><code>stream</code></li>
                    <li><code>stream_options</code></li>
                    <li><code>tools</code></li>
                </ul>
            </td>
        </tr>
        <tr>
            <td>
                <a 
                    href="https://developers.openai.com/api/reference/resources/responses/methods/create"
                    target="_blank"
                ><code>/v1/responses</code></a>
            </td>
            <td>
                <ul>
                    <li><code>input</code></li>
                    <li><code>instructions</code></li>
                    <li><code>max_output_tokens</code></li>
                    <li><code>reasoning</code></li>
                    <li><code>stream</code></li>
                    <li><code>text</code></li>
                    <li><code>tools</code></li>
                </ul>
            </td>
        </tr>        
        <tr>
            <td colspan="2">
                <p>
                    🫵💪❤️ You can help us improve the compatibility! 😊
                </p>
                <p>
                    Check out the
                    <a 
                        href="https://github.com/intentee/paddler/issues?q=is%3Aissue%20state%3Aopen%20label%3Acompatibility%20label%3Aopenai"
                    >GitHub issues</a>, or add your own.
                </p>
            </td>
        </tr>
    </tbody>
</table>

## Token usage

The examples below show only the relevant fields from the requests and responses.

Both compatibility endpoints report token usage in OpenAI's own format. The numbers come from Paddler's per-kind token counting (see [Token classification and usage count](docs/starting-out/token-classification-and-usage-count)); the compatibility service simply renames the fields to match OpenAI.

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

In Paddler 2.1, we provided some libraries and tools in the code to make it easier to contribute to the compatibility
efforts. If you want to start helping us, you can check out the
[GitHub issues tagged with the "compatibility" label](https://github.com/intentee/paddler/issues?q=is%3Aissue%20state%3Aopen%20label%3Acompatibility%20label%3Aopenai).
