+++
description = "Run large language models on your own hardware and distribute requests across servers with Paddler."
id = "docs-initial-page"
layout = "LayoutDocumentationPage"
title = "What is Paddler?"

[[collection]]
name = "documentation_pages"
parent = "docs/introduction/index"
+++

Paddler is an open-source LLM inference server and load balancer. Run GGUF models on your own CPUs or GPUs and send requests to one inference API.

Paddler comes as one binary with two roles.

- The **balancer** receives requests from your application. It routes them to available agents and can queue requests when all slots are busy.
- An **agent** loads a copy of the model and runs it with the built-in llama.cpp library. Each **slot** lets the agent handle one request at a time.

A balancer and its agents form a **cluster**. Start both roles on your computer. When you need to serve more requests at once, add agents on other machines. Each machine needs enough memory for its own copy of the model.

<ClusterDemo />

## Where do I start?

For the command line, [install Paddler](docs/introduction/installation) and [set up a basic cluster](docs/starting-out/set-up-a-basic-llm-cluster). You'll load a small model and send your first prompt.

If you prefer a graphical interface, try the [desktop app (beta)](docs/desktop-app/introduction).
