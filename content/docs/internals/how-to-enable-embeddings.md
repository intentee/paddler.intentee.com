+++
description = "To generate embeddings, enable them in the web admin panel or through the API."
layout = "LayoutDocumentationPage"
title = "How to enable embeddings"

[[collection]]
after = "docs/internals/buffered-requests"
name = "documentation_pages"
parent = "docs/internals/index"
+++

Enabling embeddings disables token generation for the entire cluster. If you're serving chat requests, use a separate cluster for embeddings or switch modes when you’re ready to stop serving chat.

## Enabling embeddings in the web admin panel

In the "Model" section, check the `enable_embeddings` checkbox at the bottom of the inference parameters list. You can also select the pooling type from the dropdown. Next, apply your changes.

<Figure 
    alt="Enabling embeddings and selecting a pooling type in the Model section"
    src="resources/media/how-to-enable-embeddings/enable-embeddings-web.avif"
/>

## Enabling embeddings through API

`enable_embeddings` should be set to `true` in the [PUT request to change the balancer's desired state](api/management-service/put-balancer-desired-state). 

Pooling type can also be specified in that request.

## Mixing embedding and generation requests

The setting applies to every agent connected to the balancer. Adding more agents to the same cluster won't let you serve both kinds of requests at once.

While embeddings are enabled, HTTP token generation requests return `501 Not Implemented`. To resume generation, clear `enable_embeddings`, apply your changes and wait for the agents to load a model that supports generation.
