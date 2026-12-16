+++
description = "Discover the value of self-hosting LLMs with Paddler, including how to control and predict costs, manage data privacy, and be independent from changes in closed-source models."
layout = "LayoutDocumentationPage"
title = "Why Paddler?"

[[collection]]
after = "docs/introduction/what-is-paddler"
name = "documentation_pages"
parent = "docs/introduction/index"
+++

Paddler helps you host open-source models on your own infrastructure. 

## Cost control

With a hosted API, what you pay can vary with every token your users send and receive. When you host a model yourself, you decide what hardware to buy or rent and when to add capacity.

To compare costs, include hardware, energy and maintenance. How much you use the machines makes a difference, especially if they're idle for long periods.

## Data privacy

You can process prompts and responses inside your own infrastructure. You control who has access to the servers and what your applications log or send to third parties.

## Reliability and independence

If your model provider goes down, the features that depend on it go down too. There's a subtler risk. A model update can change how a copilot answers questions or how a support assistant talks to your customers.

With Paddler you decide when to switch models. Try a new version in a separate cluster, compare responses on real examples from your application and [switch models](docs/starting-out/model-swapping) when you're satisfied. You're also responsible for keeping the cluster available and planning for the time it takes to load each model.
