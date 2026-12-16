+++
description = "Verify which model each agent loaded and troubleshoot failed model changes."
layout = "LayoutDocumentationPage"
title = "Is the model ready?"

[[collection]]
after = "docs/troubleshooting/connections"
name = "documentation_pages"
parent = "docs/troubleshooting/index"
+++

A successful [health check](api/common-endpoints/health-check) tells you the service responds. A `204` after [updating the desired state](api/management-service/put-balancer-desired-state) tells you the balancer accepted your settings. Give the agents time to download and load the model.

## Check the agents

Open **Dashboard** or run this command against the management address.

```bash
curl -sS http://127.0.0.1:8060/api/v1/agents
```

1. Look for each agent you expected. If the list is empty, [check the management connection](docs/troubleshooting/connections).
2. Compare each agent's `model_path` with the model you selected. A downloaded model may appear under a local cache path.
3. Look for `state_application_status` of `Applied` and a positive `slots_total`. Check `issues` for loading problems. If every slot is busy, the next request may [wait in the queue](docs/internals/buffered-requests).
4. [Send a test prompt](docs/starting-out/generating-tokens-and-embeddings) and look for the reply and `Done`. For an embedding cluster, [send a test document](docs/internals/how-to-enable-embeddings) instead. A successful request checks one route through the cluster. Inspect every agent before considering a rollout complete.

## The model won't load

Open **Issues** next to the affected agent or read its [issue report](api/management-service/get-agents). For a missing Hugging Face model, confirm the repository, revision and filename. For local files, check the path and read permissions on each agent. Reapply the corrected [model settings](docs/starting-out/loading-models-and-models-cache) and repeat the checks.

For automation, set a deadline that allows for the first download. Stop on a configuration error or when the deadline expires. Record the affected agent, model path and issue before [restoring the previous configuration](docs/paddler-in-your-project/upgrades).
