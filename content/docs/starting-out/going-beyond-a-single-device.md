+++
description = "Start two agents on separate machines, load a shared model configuration and verify inference."
layout = "LayoutDocumentationPage"
title = "Run on multiple machines"

[[collection]]
after = "docs/starting-out/multi-agent-fleet"
name = "documentation_pages"
parent = "docs/paddler-in-your-project/index"
+++

Let's run the [two agents](docs/starting-out/multi-agent-fleet) on separate machines. We'll start a new balancer, select a model from the management network and test it from the application network.

Replace the addresses below with addresses on your network. For this example the balancer has two interfaces, and the two subnets have no route to each other. Use trusted networks or provide an encrypted tunnel for these HTTP and WebSocket connections.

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

Run this on the first machine.

```bash
paddler agent --management-addr 10.0.0.10:8060 --slots 4 --name agent-1
```

Run this on the second machine.

```bash
paddler agent --management-addr 10.0.0.10:8060 --slots 4 --name agent-2
```

Agents also need access to the model. For an isolated subnet, put the model on each machine at the same path or use an internal file server. For downloads from Hugging Face, allow outbound access to the download service. See [model sources and caching](docs/starting-out/loading-models-and-models-cache).

## Choose the model

This new balancer starts without a model. From a trusted machine on the management subnet, save the [complete example payload](api/management-service/put-balancer-desired-state) as `model.json`. It selects the same Qwen3 model as the first guide. Run these commands in the directory containing the file.

```bash
curl -i -X PUT http://10.0.0.10:8060/api/v1/balancer_desired_state \
  -H 'Content-Type: application/json' --data-binary @model.json
curl -sS http://10.0.0.10:8060/api/v1/agents
```

The first command should return `204 No Content`. Repeat the second while the model loads. [Check both agents](docs/troubleshooting/readiness) for the expected model and four slots each.

## Send a prompt

On the application subnet, send the same question to the new inference address.

```bash
curl -N http://192.168.1.10:8061/api/v1/continue_from_conversation_history \
  -H 'Content-Type: application/json' \
  -d '{
    "add_generation_prompt": true,
    "enable_thinking": false,
    "max_tokens": 100,
    "conversation_history": [
      {"role": "user", "content": "What is the capital of Poland?"}
    ]
  }'
```

Look for `generated_by` with one of the two agent names, the answer in `ContentToken` messages and a final `Done`. If the request fails, [check both connections](docs/troubleshooting/connections). To keep this model selection after a restart, [save the balancer state](docs/starting-out/running-the-balancer-with-state-database).

Keep the existing `--inference-addr` and `--management-addr` values when you restart. Append `--state-database file:///path/to/your/file.json` to the balancer command above, replacing the path with your saved file. The storage guide uses local addresses for its own example.
