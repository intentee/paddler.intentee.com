+++
description = "Define tools, read parsed function calls and send the result back to a model."
layout = "LayoutDocumentationPage"
title = "Call a function"

[[collection]]
after = "docs/internals/how-to-enable-embeddings"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

Your application supplies functions in the `tools` field of a [conversation request](api/inference-service/continue-from-conversation-history). The model proposes a call. Your application decides whether to run it and returns the result to the conversation.

Choose a model and chat template that support tools. By default, Paddler streams the call as text in the model's own format. Use `parse_tool_calls: true` for structured arguments and validation against your function's JSON Schema.

## Get weather example

### Payload

```json
{
    "add_generation_prompt": true,
    "enable_thinking": true,
    "max_tokens": 400,
    "tools": [
        {
            "type": "function",
            "function": {
                "name": "get_weather",
                "description": "Get the current weather information for a specified location.",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "location": {
                            "type": "string",
                            "description": "The city and state, e.g. San Francisco, CA"
                        },
                        "unit": {
                            "type": "string",
                            "enum": ["celsius", "fahrenheit"],
                            "description": "The temperature unit to use. Defaults to fahrenheit."
                        }
                    },
                    "required": ["location"]
                }
            }
        }
    ],
    "conversation_history": [
        {
            "role": "system",
            "content": "You are a helpful assistant that provides weather information"
        },
        {
            "role": "user",
            "content": "What is the weather like in New York City?"
        }
    ]
}
```

### Response

```txt
<tool_call>
{
    "name": "get_weather",
    "arguments": {
        "location": "New York City, NY",
        "unit": "fahrenheit"
    }
}
</tool_call>
```

## Manage zoo animals example

### Zoo request

```json
{
    "add_generation_prompt": true,
    "enable_thinking": true,
    "max_tokens": 4000,
    "tools": [
        {
            "type": "function",
            "function": {
                "name": "manage_zoo_animals",
                "description": "Create, read, update, or delete zoo animal records in the system.",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "action": {
                            "type": "string",
                            "enum": ["create", "read", "update", "delete"],
                            "description": "The action to perform on the zoo animal record."
                        },
                        "animal": {
                            "type": "object",
                            "description": "The zoo animal record to create, read, update, or delete.",
                            "properties": {
                                "name": { 
                                    "type": "string", 
                                    "description": "The name of the animal." 
                                },
                                "species": { 
                                    "type": "string", 
                                    "description": "The species of the animal." 
                                },
                                "age": { 
                                    "type": "integer", 
                                    "description": "The age of the animal in years." 
                                }
                            },
                            "required": ["name", "species", "age"],
                            "additionalProperties": { "type": "string" }
                        }
                    },
                    "required": ["animal"]
                }
            }
        }
    ],
    "conversation_history": [
        {
            "role": "system",
            "content": "You are a helpful assistant that manages zoo"
        },
        {
            "role": "user",
            "content": "I need to register a new kangaroo, he's 2 years old, his name is Johnson"
        }
    ]
}
```

### Zoo tool call

```txt
<tool_call> 
{
    "name": "manage_zoo_animals", 
    "arguments": {
        "action": "create", 
        "animal": {
            "name": "Johnson", 
            "species": "kangaroo", 
            "age": 2
        }
    } 
}
</tool_call>
```

## Structured tool calls

By default, a tool call is streamed back as raw text in whatever format the model emits (as in the examples above). To get a single, consistent parsed result regardless of the model, set `parse_tool_calls` to `true` in your request (alongside `tools`).

With it enabled, Paddler parses the model's output and returns a `ToolCallParsed` result:

```json
{
    "Response": {
        "generated_by": "agent-1",
        "request_id": "123456",
        "response": {
            "GeneratedToken": {
                "ToolCallParsed": [
                    {
                        "id": "call_0",
                        "name": "get_weather",
                        "arguments": {
                            "ValidJson": {
                                "location": "New York City",
                                "unit": "fahrenheit"
                            }
                        }
                    }
                ]
            }
        }
    }
}
```

Each parsed call has an `id`, the function `name`, and `arguments`. `arguments` is tagged - `ValidJson` holds the parsed object when the model produced valid JSON, and `InvalidJson` holds the raw string when it did not.

### Troubleshooting

If parsing or validation does not succeed, you get one of these instead of `ToolCallParsed`:

- `ToolCallParseFailed`: the tool-call text could not be parsed.
- `ToolCallValidationFailed`: it parsed, but did not match the tool's parameter schema.
- `UnrecognizedToolCallFormat`: the output did not match a recognized tool-call format (includes the raw text).
- `ToolSchemaInvalid`: the `parameters` schema you supplied in `tools` is not a valid JSON Schema.

## Return the weather result

For the example above, wait for the full call and `Done`. Check the function name and arguments against the operations your application allows. Reject invalid arguments. In this example, a mock `get_weather` returns `72°F and sunny` for New York City.

For a model using the [Qwen3 chat template](https://huggingface.co/Qwen/Qwen3-0.6B/blob/main/tokenizer_config.json), keep the original messages, append the assistant's tool call and follow it with a `tool` message containing the result. Here we have one call, so the result immediately follows its request. Use the actual arguments your model returned. Other templates may use a different format.

```bash
curl -N http://127.0.0.1:8061/api/v1/continue_from_conversation_history \
  -H 'Content-Type: application/json' \
  -d '{
    "add_generation_prompt": true,
    "enable_thinking": false,
    "max_tokens": 100,
    "conversation_history": [
      {"role": "system", "content": "You are a helpful assistant that provides weather information"},
      {"role": "user", "content": "What is the weather like in New York City?"},
      {"role": "assistant", "content": "<tool_call>\n{\"name\":\"get_weather\",\"arguments\":{\"location\":\"New York City, NY\",\"unit\":\"fahrenheit\"}}\n</tool_call>"},
      {"role": "tool", "content": "72°F and sunny"}
    ]
  }'
```

Read the [content tokens](api/introduction/streaming-tokens) for the final answer and check for `Done`.
