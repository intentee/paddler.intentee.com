+++
description = "Learn how to use OpenCode with a Paddler cluster"
layout = "LayoutDocumentationPage"
title = "Connect OpenCode"

[[collection]]
after = "docs/migrating-to-paddler/openai-compatibility"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

OpenCode works with any OpenAI-compatible API, so it can use your Paddler cluster as its model provider.

## Start the balancer with the OpenAI-compatible service

OpenCode connects through Paddler's [OpenAI compatibility](docs/migrating-to-paddler/openai-compatibility) service. It is not enabled by default, so make sure to start the balancer with the `--compat-openai-addr` parameter:

```bash
paddler balancer \
    --compat-openai-addr 127.0.0.1:8070 \
    --inference-addr 127.0.0.1:8061 \
    --management-addr 127.0.0.1:8060 \
    --web-admin-panel-addr 127.0.0.1:8062
```

If you already have a local balancer, [save its settings](docs/starting-out/running-the-balancer-with-state-database) and stop it before using the command above. Start an agent as shown in [Run your first model](docs/starting-out/set-up-a-basic-llm-cluster).

## Load a model that supports tool calling

[Load a model](docs/starting-out/loading-models-and-models-cache) that supports [function calling](docs/starting-out/using-function-calling). OpenCode edits files through tool calls, so without it, you'd only get descriptions of the changes.

## Configure OpenCode

Paddler is not one of OpenCode's built-in providers, so you need to add it as a custom one. Below is an example of an OpenCode config; you can put it in `opencode.json` in your project root, or in `~/.config/opencode/opencode.json` if you want it available everywhere:

```JSON
{
  "$schema": "https://opencode.ai/config.json",
  "model": "paddler/local",
  "provider": {
    "paddler": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "Paddler",
      "options": {
        "baseURL": "http://127.0.0.1:8070/v1"
      },
      "models": {
        "local": {
          "name": "Qwen 3.6"
        }
      }
    }
  }
}
```

A few things about this configuration:

- `baseURL` is the address you passed to `--compat-openai-addr`, with `/v1` at the end.
- The [model ID is a label](api/compatibility-services/openai). The cluster serves the model you selected in Paddler.

You can find more information about adding a custom provider in [OpenCode's documentation](https://opencode.ai/docs/providers/#custom-provider).


## Run OpenCode

Finally, run `opencode` in your project. Paddler will show up as a provider, with the models you declared in the configuration, for example:

<Figure 
    alt="OpenCode running with Paddler as the model provider"
    src="resources/media/opencode/opencode-paddler-provider.avif"
    width="2264" height="956"
/>
