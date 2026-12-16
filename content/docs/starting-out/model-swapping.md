+++
description = "Swap models dynamically using the API or the web admin panel, without restarting the balancer or the agents."
layout = "LayoutDocumentationPage"
title = "Switch models"

[[collection]]
after = "docs/starting-out/managing-paddler-through-api"
name = "documentation_pages"
parent = "docs/paddler-in-your-project/index"
+++

To switch models, update the balancer's desired state. The balancer and agents keep running while each agent loads the new model. Plan for reduced capacity during the switch. Requests may [wait in the queue or time out](docs/internals/buffered-requests).

Save the [current configuration](api/management-service/get-balancer-desired-state) first so you can restore it. Choose a [model source](docs/starting-out/loading-models-and-models-cache) that all agents can reach.

## Through the web admin panel

In the "Model" section, change the "Base Model URI" (and the "Multimodal Projection URI", if you use multimodal models) to the new model, then click "Apply changes". The agents switch automatically.

<Figure
    loading="eager"
    alt="Swapping models in the web admin panel"
    src="resources/media/model-swapping/swapping-model-web-admin-panel.avif"
    width="2028" height="1794"
/>

## Through the API

Send a [PUT request to change the balancer's desired state](api/management-service/put-balancer-desired-state) with the new `model`, the same request you use to load a model initially. A successful response means the balancer accepted your configuration. To check readiness, [list the agents](api/management-service/get-agents). For each one, look for `state_application_status` set to `Applied`, check `model_path` and inspect `issues` if the expected model hasn't loaded.

After either method, [verify the model and send a test request](docs/troubleshooting/readiness).
