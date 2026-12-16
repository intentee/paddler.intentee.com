+++
description = "WebSocket /api/v1/inference_socket - Handle persistent connections with JSON-RPC-like protocol supporting ContinueFromConversationHistory and ContinueFromRawPrompt methods."
layout = "LayoutDocumentationPage"
title = "WebSocket endpoint"

[[collection]]
after = "api/inference-service/generate-embedding-batch"
name = "api_pages"
parent = "api/inference-service/index"
+++

Generally, conversational applications require a lot of back-and-forth communication between the client and the server.
WebSocket allows for a persistent connection, which reduces the overhead of establishing a new connection for each
request.

Paddler's inference endpoint multiplexes and demultiplexes multiple requests over a single connection, so you can
reuse the same socket for multiple requests at the same time.

## Endpoint

```
Method: WebSocket
Path: /api/v1/inference_socket
```

## Protocol

Connect to `ws://127.0.0.1:8061/api/v1/inference_socket` for a local cluster. Like [JSON-RPC](https://www.jsonrpc.org/), Paddler associates each response with a request ID. Wrap the HTTP parameters in a `Request` object with a unique `id` and a `request` keyed by method name. See the complete examples below.

Responses for different requests can arrive interleaved. Match `request_id` to the ID you sent. For example, one token for request `123456` looks like this:

```JSON
{
    "Response": {
        "generated_by": "agent-1",
        "request_id": "123456",
        "response": {
            "GeneratedToken": { "ContentToken": "Hello" }
        }
    }
}
```

## Supported methods

### Continue from conversation history

This method works exactly the same as its [HTTP counterpart](api/inference-service/continue-from-conversation-history).
You only need to wrap the request in the envelope and pass it to the WebSocket endpoint.

```JSON
{
    "Request": {
        "id": "123456",
        "request": {
            "ContinueFromConversationHistory": {
                "add_generation_prompt": true,
                "enable_thinking": false,
                "max_tokens": 400,
                "conversation_history": [
                    {"role": "user", "content": "Hello, how are you?"}
                ]
            }
        }
    }
}
```

After that you will receive a stream of responses, each containing a generated token. You can follow the HTTP docs for
the response format.

### Continue from raw prompt

Same as above, but you can follow input/output specification of the 
[Continue from raw prompt](api/inference-service/continue-from-raw-prompt) instead:

```JSON
{
    "Request": {
        "id": "123456",
        "request": {
            "ContinueFromRawPrompt": {
                "max_tokens": 400,
                "raw_prompt": "Hello, how are you?"
            }
        }
    }
}
```

For either method, a successful stream ends with a `Done` message carrying token usage:

```JSON
{
    "Response": {
        "generated_by": "agent-1",
        "request_id": "123456",
        "response": {
            "GeneratedToken": {
                "Done": {
                    "usage": {
                        "prompt_tokens": 12,
                        "cached_prompt_tokens": 0,
                        "input_image_tokens": 0,
                        "input_audio_tokens": 0,
                        "content_tokens": 34,
                        "reasoning_tokens": 0,
                        "tool_call_tokens": 0,
                        "undeterminable_tokens": 0
                    }
                }
            }
        }
    }
}
```
