+++
description = "Start Paddler's balancer with a web admin panel. Navigate to the panel in a web browser and use it to monitor your Paddler setup, change models, apply custom chat templates, customize inference parameters, and test the inference through a chat UI."
layout = "LayoutDocumentationPage"
title = "Using the web admin panel"

[[collection]]
after = "docs/starting-out/set-up-a-basic-llm-cluster"
name = "documentation_pages"
parent = "docs/starting-out/index"
+++

Paddler comes with a built-in web admin panel that offers a convenient way to manage your Paddler cluster and understand its status. It gives an overview of all of your agents and other services running in the cluster, allows you to select the model and manage the inference parameters, and provides a chat interface to easily test your setup.

## Enabling the web admin panel

If you followed [the basic cluster guide](docs/starting-out/set-up-a-basic-llm-cluster), your panel is already running. Open [the Dashboard](http://127.0.0.1:8062) in your browser.

If you enabled the panel in the [desktop app](docs/desktop-app/using-the-desktop-app), use the button in the cluster manager’s window to open it in your browser.

For other CLI setups, include `--web-admin-panel-addr 127.0.0.1:8062` when starting the balancer. If a balancer is already running on the same ports, stop it before restarting it with the flag. Save your settings first if you're running without a [state database](docs/starting-out/running-the-balancer-with-state-database).

## Navigating the web admin panel

The web admin panel consists of the following sections:

### Dashboard

<Figure 
    alt="Paddler dashboard"
    src="resources/media/using-web-admin-panel/paddler-dashboard.avif"
/>

This is the main page that gives you an overview of your cluster, including all of the agents you started. Specifically, you will see:

- The current address and port of the inference service (used by applications that connect to it to obtain tokens or embeddings)
- The current address and port of the management service (which controls the whole Paddler setup)
- The status of the buffer, including how many requests are currently in the buffer, the maximum number of requests the buffer can take, and the maximum time each individual request can stay in the buffer before it times out. Buffering requests is an important feature of Paddler, discussed in more detail in the [Buffering requests](docs/internals/buffered-requests) page.
- A list of all agents currently connected to the management service, including their names, the number of slots, and the model and its metadata.

<Note>
    The Dashboard updates live. Watch the number of busy slots and queued requests as you send prompts.
</Note>

Once you have a model added, you will also see the model name and its metadata next to each agent (click the "Metadata" button to preview it). 

<Figure 
    alt="Model's metadata"
    src="resources/media/using-web-admin-panel/paddler-model-metadata.avif"
/>

If the model you're using contains a chat template, you can preview the template's content by clicking the "Chat template" button inside the model metadata dialog.

<Figure 
    alt="Model's chat template"
    src="resources/media/using-web-admin-panel/paddler-model-chat-template.avif"
/>

Finally, if there are any issues with processing the requests, you see an "Issues" button next to the affected agent. Clicking it gives you more info you can use to troubleshoot the problem.

<Figure 
    alt="Issues"
    src="resources/media/using-web-admin-panel/paddler-issues.avif"
/>


### Model 

<Figure 
    alt="Model section"
    src="resources/media/using-web-admin-panel/paddler-model.avif"
/>

If you’re trying Paddler for the first time, [load the small Qwen model from the basic cluster guide](docs/starting-out/set-up-a-basic-llm-cluster).
Paddler uses llama.cpp internally, so it supports all models in the GGUF format that llama.cpp supports. 

You can point to a model in three ways: a Hugging Face file URL, a direct download (`http(s)`) URL, or a local file on the agent's machine, for example `agent:///path/to/your/model.gguf`. 
If your model supports vision, you can also provide a multimodal projection file to enable [adding images in conversations](docs/starting-out/using-multimodal-models).

You also need to tell Paddler how to find the chat template for the model. 
You can either use a model that already provides the template, or you can add your own template when applying the model. 
Either way, properly configured chat templates determine whether the model produces meaningful responses.

Finally, Paddler allows you to customize the inference parameters for your model. 


### Prompt

<Figure 
    alt="Prompt section"
    src="resources/media/using-web-admin-panel/paddler-prompt.avif"
/>

This section gives you a convenient GUI to test your Paddler cluster by sending actual inference requests. Open the Prompt section in one browser tab and the Dashboard in another. Send requests from the Prompt section, then watch the Dashboard process them in real-time.
