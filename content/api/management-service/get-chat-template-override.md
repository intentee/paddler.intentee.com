+++
description = "GET /api/v1/agent/{agent_id}/chat_template_override - Get chat template override content."
layout = "LayoutDocumentationPage"
title = "Get chat template override"

[[collection]]
after = "api/management-service/get-buffered-requests-stream"
name = "api_pages"
parent = "api/management-service/index"
+++

Read the custom chat template for an agent. Replace `{agent_id}` with its `id` from [Get agents](api/management-service/get-agents).

## Endpoint

```
Method: GET
Path: /api/v1/agent/{agent_id}/chat_template_override
```

## Response

```JSON
{
  "content": "My custom chat template content"
}
```
