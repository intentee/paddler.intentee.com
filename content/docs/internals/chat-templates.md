+++
description = "Add a custom chat template through the web admin panel or the API, or use the chat template provided by the model."
layout = "LayoutDocumentationPage"
title = "Chat templates"

[[collection]]
after = "docs/internals/buffered-requests"
name = "documentation_pages"
parent = "docs/internals/index"
+++

A chat template turns a list of messages into the text a model expects. It tells the model where the system instructions, user messages and assistant replies begin and end.

Use the template packaged with the model when available. If you need a custom format, [compare the results](docs/best-practices/how-to-control-response-quality) on a few representative conversations.

## Adding the chat template in the web admin panel

In the "Model" section, select the "Use my chat template" option, and then click the "Edit chat template" button to add your own template.

## Adding the chat template through API

Use the [Balancer desired state endpoint](api/management-service/put-balancer-desired-state) to provide your template.
