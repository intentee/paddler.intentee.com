+++
description = "Access Paddler's API documentation to manage Paddler and generate tokens and embeddings via API."
layout = "LayoutDocumentationPage"
title = "Managing Paddler through API"

[[collection]]
after = "docs/starting-out/running-the-balancer-with-state-database"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

Use the [management API](api/introduction/using-paddler-api) on port `8060` to [select a model](api/management-service/put-balancer-desired-state) and [check the agents](api/management-service/get-agents). Agents use a separate WebSocket connection to the same service.

Applications use the inference service on port `8061` by default. You can [generate tokens over HTTP](api/inference-service/continue-from-conversation-history) or [WebSocket](api/inference-service/websocket-endpoint). Use HTTP for [embedding batches](api/inference-service/generate-embedding-batch).
