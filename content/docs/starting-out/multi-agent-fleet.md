+++
description = "Start multiple agents alongside Paddler's balancer to form a fleet. Name the agents, adjust their number of slots, and use the web admin panel to observe how requests are distributed among the slots."
layout = "LayoutDocumentationPage"
title = "Multi-agent fleet"

[[collection]]
after = "docs/starting-out/using-multimodal-models"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

Previously, we've started Paddler locally with a single agent. Let's now learn how to start multiple agents alongside the balancer, forming a fleet.

## Starting the balancer with the web admin panel enabled

If you're continuing from the basic cluster guide, keep the balancer running and stop the previous agent with `Ctrl+C`. If you're starting from scratch, run this command once:

```bash
paddler balancer --inference-addr 127.0.0.1:8061 --management-addr 127.0.0.1:8060 --web-admin-panel-addr 127.0.0.1:8062
```

## Starting the first agent

Open [the Dashboard](http://127.0.0.1:8062). In another terminal, start an agent with four slots. Giving it a name makes it easier to follow in the Dashboard and API.

```bash
paddler agent --management-addr 127.0.0.1:8060 --slots 4 --name agent-1
```

Once you run the command above, the dashboard will update instantly, showing the newly registered agent.

## Creating a multi-agent fleet

<Note>
    In our example, we are starting all agents on the same device, which will work just fine. The ideal setup, though, is to have each agent running on its own separate server and to give it slots to handle requests in parallel.
</Note>

Let's add two more agents to the fleet, repeating the step from above, but of course, we will use different names for each new agent.

In a new terminal window, run:

```bash
paddler agent --management-addr 127.0.0.1:8060 --slots 4 --name agent-2
```

You'll notice the dashboard will update automatically again. 

Open another window, and run:

```bash
paddler agent --management-addr 127.0.0.1:8060 --slots 4 --name agent-3
```

We now have a fleet of three agents, each distinguishable by its custom name, connected to the balancer in the management service via a WebSocket connection. The balancer routes incoming requests to available agents.

## Testing the request distribution

Paddler's web admin panel comes with a GUI that lets you test your Paddler setup. To use it, we first need to load a model and specify the chat template. We can do that via Paddler's web admin panel, in the "Model" section.

For our example, let's use `Qwen3-0.6B-GGUF`, which is a convenient small model for testing, and it comes with a chat template. 

We'll load the model from Hugging Face by providing the model's link `https://huggingface.co/Qwen/Qwen3-0.6B-GGUF/blob/main/Qwen3-0.6B-Q8_0.gguf` into the input, select the "Use the chat template provided by the model" option, and submit the form. 

As soon as Paddler downloads the model, you'll notice the model's name on the dashboard.

That's all we need to start testing. Now, let's open the dashboard in one web browser tab, and the "Prompt" page in at least two other tabs. In each of the "Prompt" tabs, we'll enter a prompt and submit it. Watch the Dashboard to see which agents handle the requests. Two requests may use two slots on the same agent. Try several concurrent prompts to see how the distribution changes as slots fill up.
