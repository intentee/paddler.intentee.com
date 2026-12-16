+++
description = "Look up Paddler balancer and agent flags, defaults, addresses and timeouts."
layout = "LayoutDocumentationPage"
title = "Command-line options"

[[collection]]
name = "documentation_pages"
parent = "docs/reference/index"
+++

The same binary runs both roles. Use `paddler balancer --help` and `paddler agent --help` to check the options in your build. The defaults below are for Paddler v4.1.0.

## Balancer addresses

- `--inference-addr` defaults to `127.0.0.1:8061`. Applications send prompts and documents here.
- `--management-addr` defaults to `127.0.0.1:8060`. Agents and trusted administrators connect here.
- `--web-admin-panel-addr` enables the optional [web admin panel](docs/starting-out/using-web-admin-panel) in builds that include it. We use `127.0.0.1:8062`.
- `--compat-openai-addr` enables the [OpenAI-compatible service](api/compatibility-services/openai). We use `127.0.0.1:8070`.
- `--inference-cors-allowed-host` and `--management-cors-allowed-host` each take one browser origin. Repeat a flag to [allow multiple origins](docs/internals/cors-configuration).

## Capacity and timeouts

- `--max-buffered-requests` sets the queue limit in requests. The default is `30`.
- `--buffered-request-timeout` limits the wait for a free slot. The default is `10000` milliseconds.
- `--inference-item-timeout` limits the wait for the next token or embedding. The default is `30000` milliseconds.

See [how the request queue works](docs/internals/buffered-requests) before adjusting these limits.

## Storage and monitoring

- `--state-database` defaults to `memory://`. Use a [file URL](docs/starting-out/running-the-balancer-with-state-database) to keep settings across restarts.
- `--statsd-addr` enables [StatsD reporting](docs/starting-out/reporting-metrics) at the given host and port.
- `--statsd-prefix` defaults to `paddler_`. The reporting interval, `--statsd-reporting-interval`, defaults to `10000` milliseconds.

## Agent

- `--management-addr` is required. Supply the management address of the balancer.
- `--slots` is required. Choose how many requests the agent can handle at once.
- `--name` is optional. Give each agent a distinct name so you can recognize it in the Dashboard and API.

Try the flags in [Run your first model](docs/starting-out/set-up-a-basic-llm-cluster).
