+++
description = "Run large language models on your own hardware and distribute requests across servers with Paddler."
id = "docs-initial-page"
layout = "LayoutDocumentationPage"
title = "What is Paddler?"

[[collection]]
name = "documentation_pages"
parent = "docs/introduction/index"
+++

Paddler lets you run large language models (LLMs) on your own hardware. Your application sends requests to one API, whether you have a single computer or a whole fleet.

Paddler comes as one binary with two roles:

- The **balancer** receives requests from your application. It routes them to available agents and can queue requests when all agents are busy.
- An **agent** loads your model and runs inference using the built-in llama.cpp library. You don't need to install a separate inference server.

A balancer and one or more agents form a **cluster**. You can run both roles on the same computer to try Paddler, then add agents on other machines as you need them.

## Where do I start?

For the command line, [install Paddler](docs/introduction/installation) and [set up a basic cluster](docs/starting-out/set-up-a-basic-llm-cluster). You'll load a small model and send your first prompt.

If you prefer a graphical interface, try the [desktop app (beta)](docs/desktop-app/introduction).
