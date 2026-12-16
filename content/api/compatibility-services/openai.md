+++
description = "Use Paddler with OpenAI clients. Check the base URL, model label and supported request fields."
layout = "LayoutDocumentationPage"
title = "OpenAI compatibility"

[[collection]]
name = "api_pages"
parent = "api/compatibility-services/index"
+++

[Enable the compatibility service](docs/migrating-to-paddler/openai-compatibility) and load a chat model. The examples use `http://127.0.0.1:8070/v1` as the base URL. A local Paddler listener needs no OpenAI account or key. If your SDK requires a key, use a placeholder such as `local` for this setup.

## Send a chat request

The cluster's [model setting](docs/starting-out/model-swapping) selects the model. The `model` field below is a client label. Changing it won't switch models.

```bash
curl -sS http://127.0.0.1:8070/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{
    "model": "local",
    "messages": [{"role": "user", "content": "What is the capital of Poland?"}],
    "stream": false
  }'
```

Read the answer in `choices[0].message.content`. For example, the reply might say “The capital of Poland is Warsaw.” See [how token usage is reported](docs/migrating-to-paddler/openai-compatibility).

## Supported POST endpoints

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
                    <li><code>model</code> (label)</li>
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
                    <li><code>model</code> (label)</li>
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
    </tbody>
</table>

Use the [native inference API](api/inference-service/continue-from-conversation-history) for Paddler-specific options such as grammars.
