+++
description = "Start Paddler's balancer and a single agent to create a basic LLM cluster on a local machine."
layout = "LayoutDocumentationPage"
title = "Run your first model"

[[collection]]
after = "docs/introduction/installation"
name = "documentation_pages"
parent = "docs/introduction/index"
+++

Let's run a balancer and one agent on your computer, load a small model and ask it a question.

## Prerequisites

[Install Paddler](docs/introduction/installation) and open two terminals. Run `paddler --help` in each to check that both can find the binary. You'll need access to Hugging Face for the first model download.

## Starting a basic cluster

In **terminal 1**, start the balancer. Leave it running while you follow the rest of the guide.

```bash
paddler balancer --inference-addr 127.0.0.1:8061 \
  --management-addr 127.0.0.1:8060 \
  --web-admin-panel-addr 127.0.0.1:8062
```

All three addresses are local to your computer.

- Applications send prompts to the **inference service** on port `8061`.
- Agents connect to the **management service** on port `8060`.
- You can manage the cluster in the **web admin panel** on port `8062`.

In **terminal 2**, start the agent and leave it running too.

```bash
paddler agent --management-addr 127.0.0.1:8060 --slots 2 --name my-agent
```

Each slot handles one request at a time, so this agent can work on two requests at once. The name is optional. It helps you recognize the agent in the panel and API.

Use `paddler balancer --help` or `paddler agent --help` to see all the options for each role.

## Viewing your cluster

Open the [web admin panel](http://127.0.0.1:8062) and look for `my-agent` on the Dashboard. If it's missing, check that both processes are running and that their management addresses match.

## Loading a model

The default settings use the CPU. If you installed a GPU build, set [`n_gpu_layers`](docs/starting-out/inference-parameters) in **Model** before applying your changes. Start with a few layers and check memory use.

1. Open **Model** and paste this Hugging Face file URL into the model field:
   `https://huggingface.co/Qwen/Qwen3-0.6B-GGUF/blob/main/Qwen3-0.6B-Q8_0.gguf`
2. Select **Use the chat template provided by the model** and apply your changes.
3. Return to the Dashboard. Wait for the agent to download and load the model. Check that the model appears next to `my-agent` and open **Issues** if the agent reports a problem.

## Sending your first prompt

Open **Prompt**, type “What is the capital of Poland?” and send it. You should see a reply appear as the agent generates tokens.

You can also try the same request from a third terminal using [the inference API](docs/starting-out/generating-tokens-and-embeddings).

Leave the processes running to [explore the web admin panel](docs/starting-out/using-web-admin-panel). To [add an agent](docs/starting-out/multi-agent-fleet) or [connect an OpenAI client](docs/migrating-to-paddler/openai-compatibility), follow the restart instructions in those guides.

To stop the processes, press `Ctrl+C` in each terminal. By default, the balancer forgets its configuration when it stops. To keep it across restarts, [use a state database](docs/starting-out/running-the-balancer-with-state-database).
