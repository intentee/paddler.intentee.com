+++
description = "Monitor the number of slots currently processing requests, total available slots, and buffered requests by scraping the Prometheus endpoint or pushing metrics to your StatsD server."
layout = "LayoutDocumentationPage"
title = "Monitor capacity"

[[collection]]
after = "docs/starting-out/running-the-balancer-with-state-database"
name = "documentation_pages"
parent = "docs/paddler-in-your-project/index"
+++

With [two agents and four slots each](docs/starting-out/multi-agent-fleet), seven busy slots leave room for one more request. Once all eight are busy, watch how many requests wait in the queue and how quickly it drains.

Scrape the management service with Prometheus or send gauges to StatsD.

## Provided metrics

On your local cluster, run `curl -sS http://127.0.0.1:8060/metrics` and look for these gauges.

- `paddler_slots_processing` - the number of slots currently processing requests
- `paddler_slots_total` - the total number of slots, including busy ones
- `paddler_requests_buffered` - the number of requests waiting in the queue

## Prometheus

Point Prometheus at [`/metrics`](api/management-service/get-metrics) on your balancer's management address. Restrict access to trusted hosts.

## StatsD

To send gauges to a StatsD collector, append `--statsd-addr 127.0.0.1:8125` to your existing balancer command, replacing the address with your collector's. Keep all other flags. [Save your settings](docs/starting-out/running-the-balancer-with-state-database) before you restart.

The default prefix is `paddler_`. Add `--statsd-prefix foo_` to use `foo_slots_processing`, `foo_slots_total` and `foo_requests_buffered` instead.
