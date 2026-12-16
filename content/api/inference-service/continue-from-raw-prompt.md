+++
description = "POST /api/v1/continue_from_raw_prompt - Generate token stream by sending raw prompts without applying any chat templates. Failsafe endpoint for edge cases."
layout = "LayoutDocumentationPage"
title = "Continue from raw prompt"

[[collection]]
after = "api/inference-service/continue-from-conversation-history"
name = "api_pages"
parent = "api/inference-service/index"
+++

Use this endpoint when your client has already formatted the complete prompt. Paddler passes it directly to the model without applying a chat template.

For chat, use [Continue from conversation history](api/inference-service/continue-from-conversation-history) so Paddler applies the model's template. You can also [override the template](api/management-service/put-balancer-desired-state) for the cluster.

## Endpoint

```
Method: POST
Path: /api/v1/continue_from_raw_prompt
```

## Payload

```JSON
{
    "max_tokens": 400,
    "raw_prompt": "How can I make my cat happy?"
}
```

### Parameters

#### grammar

Optional grammar that constrains the response. Accepts a `gbnf` or `json_schema` constraint. See [Constrain output with grammars](docs/starting-out/using-grammars) for details on both formats and the error cases.

#### max_tokens

Maximum number of tokens to generate in the response. This is a hard limit; use it as a failsafe to prevent the model from generating too many tokens.

#### raw_prompt

String with the raw prompt to send to the LLM.

## Response

### Success

The response body is a stream of JSON objects, one per generated token. Each token's inner key under `GeneratedToken` is the token kind. See [Continue from conversation history](api/inference-service/continue-from-conversation-history) for the full set of token kinds.

```JSON
{
    "Response": {
        "generated_by": "agent-1",
        "request_id": "123456",
        "response": {
            "GeneratedToken": {
                "ContentToken": "Hello"
            }
        }
    }
}
```

`generated_by` is the name of the agent that produced the token (its `--name`), or `null` if the agent has no name.

The stream ends with a single `Done` message that carries the token usage for the request:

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

### Error

Check the HTTP status before reading the stream. For example, a cluster configured for embeddings returns `501` for a chat request. Once the stream starts, check each line for `Error`. This example shows a request that waited too long for a free slot.

```JSON
{
    "Error": {
        "request_id": "123456",
        "error": {
            "code": 504,
            "description": "Waiting for available slot timed out"
        }
    }
}
```

A reply that stops before `Done` is incomplete. See [failed requests and timeouts](docs/troubleshooting/requests).

## Sending requests with a grammar

To constrain the response, pass a grammar in the optional `grammar` parameter:

```json
{
    "max_tokens": 20,
    "raw_prompt": "When did the Apollo 11 mission land on the Moon? Answer with the date only.",
    "grammar": {
        "type": "gbnf",
        "grammar": "root ::= [0-9] [0-9] [0-9] [0-9] \"-\" [0-9] [0-9] \"-\" [0-9] [0-9]",
        "root": "root"
    }
}
```

See [Constrain output with grammars](docs/starting-out/using-grammars) for both supported formats and the error cases.
