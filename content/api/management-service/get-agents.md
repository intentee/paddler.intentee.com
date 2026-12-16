+++
description = "GET /api/v1/agents - Get the list of all currently registered agents."
layout = "LayoutDocumentationPage"
title = "Get agents"

[[collection]]
name = "api_pages"
parent = "api/management-service/index"
+++

List the agents connected to the balancer. Each entry describes one agent, including its loaded model and how many slots are busy. An empty `agents` array means no agents are connected.

## Endpoint

```
Method: GET
Path: /api/v1/agents
```

## Response

```JSON
{
  "agents": [
    {
      "desired_slots_total": 4,
      "download_current": 0,
      "download_filename": null,
      "download_indeterminate": true,
      "download_total": 0,
      "id": "123456",
      "issues": [],
      "model_path": "path/to/your/model.gguf",
      "name": "my-agent",
      "slots_processing": 0,
      "slots_total": 4,
      "state_application_status": "Applied",
      "uses_chat_template_override": false
    }
  ]
}
```

### Is the agent ready?

Compare `model_path` with the requested model. Look for `Applied`, a positive `slots_total` and no unresolved loading issues. Subtract `slots_processing` from `slots_total` to estimate how many requests can start immediately. See [the full readiness check](docs/troubleshooting/readiness).

### Issues

For example, if the selected Hugging Face file doesn't exist, look for a report like this in `issues`. This excerpt shows only the issue, so you can identify the path to correct.

```json
{
  "issues": [
    {
      "HuggingFaceModelDoesNotExist": {
        "model_path": "Qwen/Qwen3-0.6B-GGUF/incorrect-link/.gguf"
      }
    }
  ]
}
```

Check the filename, revision and repository. [Update the desired state](api/management-service/put-balancer-desired-state) and check the agent again.
