+++
description = "Run two local agents and watch how the balancer distributes requests across eight slots."
layout = "LayoutDocumentationPage"
title = "Add an agent"

[[collection]]
after = "docs/paddler-in-your-project/for-ops-teams"
name = "documentation_pages"
parent = "docs/paddler-in-your-project/index"
+++

Let's see how Paddler distributes requests. We'll use two local agents with four slots each. Each agent loads a copy of the same model, so check that you have enough memory for both.

## Keep the balancer running

Follow [Run your first model](docs/starting-out/set-up-a-basic-llm-cluster) if you're starting from scratch. Leave terminal 1 running so the balancer remembers your model. Press `Ctrl+C` in terminal 2 to stop `my-agent`.

## Start two agents

In terminal 2, start the first agent with four slots.

```bash
paddler agent --management-addr 127.0.0.1:8060 --slots 4 --name agent-1
```

Start the second in a third terminal.

```bash
paddler agent --management-addr 127.0.0.1:8060 --slots 4 --name agent-2
```

Open the [Dashboard](http://127.0.0.1:8062) and wait for both agents to show the selected model and four slots each.

## Watch requests move through the cluster

Open **Prompt** in several tabs and send questions at the same time. Watch the busy slots on the Dashboard. Two requests can land on the same agent.

If seven slots are busy, the next request goes to the agent with the free slot. Once all eight are busy, new requests can [wait in the queue](docs/internals/buffered-requests). Eight slots let you work on eight requests at once. How fast they finish depends on your hardware.

To spread the work across machines, [move each agent to its own host](docs/starting-out/going-beyond-a-single-device).
