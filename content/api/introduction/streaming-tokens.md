+++
description = "An introduction to Paddler's endpoints that return tokens in a streaming fashion with code examples."
layout = "LayoutDocumentationPage"
title = "Streaming tokens"

[[collection]]
after = "api/introduction/using-paddler-api"
name = "api_pages"
parent = "api/introduction/index"
+++

The [conversation history](api/inference-service/continue-from-conversation-history) and [raw prompt](api/inference-service/continue-from-raw-prompt) endpoints return newline-delimited JSON over HTTP. Each line contains a complete message. This differs from [server-sent events](https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events).

A single network read can contain part of a line or several lines. Keep the unfinished part until the next read, even when a character spans two chunks.

## Example usage

With [a local cluster and a chat model running](docs/starting-out/set-up-a-basic-llm-cluster), try this JavaScript example in a modern Node.js ES module. It prints each token with its type, then reports usage when the stream ends.

```js
const response = await fetch('http://127.0.0.1:8061/api/v1/continue_from_conversation_history', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
        add_generation_prompt: true,
        enable_thinking: false,
        max_tokens: 100,
        conversation_history: [
            { role: 'user', content: 'What is the capital of Poland?' }
        ]
    })
});

if (!response.ok) {
    throw new Error('HTTP ' + response.status + ': ' + await response.text());
}

async function* messages(body) {
    let pending = '';
    for await (const chunk of body.pipeThrough(new TextDecoderStream())) {
        const lines = (pending + chunk).split('\n');
        pending = lines.pop();
        for (const line of lines) {
            if (line.trim()) yield JSON.parse(line);
        }
    }
    if (pending.trim()) yield JSON.parse(pending);
}

const tokenKinds = ['ContentToken', 'ReasoningToken', 'ToolCallToken', 'UndeterminableToken'];
let complete = false;
for await (const message of messages(response.body)) {
    if (message.Error) throw new Error(message.Error.error.description);

    const result = message.Response.response.GeneratedToken;
    if (result.Done) {
        console.log('Usage:', result.Done.usage);
        complete = true;
        break;
    }

    if (result.ToolCallParsed) {
        console.log('Parsed tool calls:', result.ToolCallParsed);
        continue;
    }
    const kind = tokenKinds.find(key => key in result);
    if (!kind) throw new Error(JSON.stringify(result));
    console.log(kind, result[kind]);
}
if (!complete) throw new Error('Stream ended before Done');
```

For a chat interface, append `ContentToken` values to the visible reply. Handle reasoning and tool calls separately. See [the response examples](api/inference-service/continue-from-conversation-history) for the message structure.
