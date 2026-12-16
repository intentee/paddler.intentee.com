+++
description = "GET /api/v1/agents/stream - Get the list of all currently registered agents in a form of a stream of server sent events (SSE)."
layout = "LayoutDocumentationPage"
title = "Stream agent status"

[[collection]]
after = "api/management-service/get-agents"
name = "api_pages"
parent = "api/management-service/index"
+++

Receive the same data as [Get agents](api/management-service/get-agents) as a stream of [server-sent events](https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events). Watch this stream to update a dashboard when slots become busy or an agent reports an issue.

## Endpoint

```
Method: GET
Path: /api/v1/agents/stream
```

## Response

Each event is a JSON object, like this one:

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
      "model_path":"path/to/your/model.gguf",
      "name": "my-agent",
      "slots_processing": 0,
      "slots_total": 4,
      "state_application_status": "Applied",
      "uses_chat_template_override": false
    }
  ]
}
```
