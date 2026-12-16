+++
description = "Check the application, agent and browser connections to the balancer."
layout = "LayoutDocumentationPage"
title = "Connection problems"

[[collection]]
name = "documentation_pages"
parent = "docs/troubleshooting/index"
+++

Start with the address your client uses. These checks assume the [local example](docs/starting-out/set-up-a-basic-llm-cluster). For a remote cluster, substitute the balancer's address on the relevant network.

## My application can't connect

Run this from the machine that sends prompts.

```bash
curl -i http://127.0.0.1:8061/health
```

Expect `200 OK` with the body `OK`. If the connection fails, check the balancer's `--inference-addr` and which hosts can reach it. A remote application needs a reachable address. On each machine, `127.0.0.1` points back to that machine.

For [OpenAI clients](api/compatibility-services/openai), check `/health` on the separate compatibility port. Use `/v1` in the client base URL. If only a browser fails, check the allowed [CORS origins](docs/internals/cors-configuration).

## My agent is missing

From the agent's machine, check `http://127.0.0.1:8060/health` using the balancer's management address. Check that the agent's `--management-addr` matches that address and that the network allows its WebSocket connection. Restart the agent and [list connected agents](api/management-service/get-agents).

## The web admin panel won't open

Start the balancer with `--web-admin-panel-addr 127.0.0.1:8062` and open `http://127.0.0.1:8062` locally. Save your [configuration](docs/starting-out/running-the-balancer-with-state-database) before restarting. If the panel opens but the Dashboard stays empty, check that the browser can reach the management service.

Once these checks pass, [verify the model](docs/troubleshooting/readiness).
