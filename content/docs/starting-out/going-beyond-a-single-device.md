+++
description = "Set up a multi-agent fleet across multiple devices."
layout = "LayoutDocumentationPage"
title = "Going beyond a single device"

[[collection]]
after = "docs/starting-out/multi-agent-fleet"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

So far, we've started a Paddler fleet with multiple agents, but everything was set up locally on a single device. Now let's set up a multi-agent fleet across multiple devices.

## Starting the balancer

Run both services on the balancer machine. You can use different interfaces to separate application traffic from management traffic.

- Make the inference service reachable by the applications that send requests. This can be a private network.
- Restrict the management service to agents and trusted clients, such as your admin panel, deployment tools and [metrics collector](docs/starting-out/reporting-metrics).

Here's an example of running the balancer this way (assuming that `192.168.1.0` and `10.0.0.0` are two different subnets with no routing between them):

```bash
paddler balancer --inference-addr 192.168.1.10:8061 --management-addr 10.0.0.10:8060 
```

## Running agents

Put the agents on the management subnet. Each agent opens an outbound connection to the balancer. In this example, we run one agent per machine with four slots each.

Let's run agent-1 on one separate device:

```bash
paddler agent --management-addr 10.0.0.10:8060 --slots 4 --name agent-1
```

And the second agent-2 on another device:

```bash
paddler agent --management-addr 10.0.0.10:8060 --slots 4 --name agent-2
```

Agents also need access to the model. For an isolated subnet, put the model on each machine at the same path or use an internal file server. For downloads from Hugging Face, allow outbound access to the download service. See [model sources and caching](docs/starting-out/loading-models-and-models-cache).
