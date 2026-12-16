+++
description = "Monitor agents, choose a model and test a prompt in the Paddler web admin panel."
layout = "LayoutDocumentationPage"
title = "Explore the dashboard"

[[collection]]
after = "docs/starting-out/set-up-a-basic-llm-cluster"
name = "documentation_pages"
parent = "docs/introduction/index"
+++

Use the web admin panel to see which agents are connected, choose a model and send a test prompt.

## Enabling the web admin panel

If you followed [the basic cluster guide](docs/starting-out/set-up-a-basic-llm-cluster), your panel is already running. Open [the Dashboard](http://127.0.0.1:8062) in your browser.

If you enabled the panel in the [desktop app](docs/desktop-app/using-the-desktop-app), use the button in the cluster manager’s window to open it in your browser.

For other CLI setups, include `--web-admin-panel-addr 127.0.0.1:8062` when starting the balancer. If a balancer is already running on the same ports, stop it before restarting it with the flag. Save your settings first if you're running without a [state database](docs/starting-out/running-the-balancer-with-state-database).

## Navigating the web admin panel

The web admin panel consists of the following sections:

### Dashboard

<Figure
    loading="eager"
    alt="Paddler dashboard"
    src="resources/media/using-web-admin-panel/paddler-dashboard.avif"
    width="2316" height="773"
/>

Check the Dashboard for the following information.

- The inference address for applications and the management address for agents.
- **Buffered requests** shows how many requests are [waiting in the queue](docs/internals/buffered-requests), the queue limit and the maximum wait.
- Each connected agent's name, slots and model.

<Note type="tip">
    The Dashboard updates live. Watch the number of busy slots and queued requests as you send prompts.
</Note>

Once you have a model added, you will also see the model name and its metadata next to each agent (click the "Metadata" button to preview it). 

<Figure 
    alt="Model's metadata"
    src="resources/media/using-web-admin-panel/paddler-model-metadata.avif"
    width="2008" height="1928"
/>

If the model you're using contains a chat template, you can preview the template's content by clicking the "Chat template" button inside the model metadata dialog.

<Figure 
    alt="Model's chat template"
    src="resources/media/using-web-admin-panel/paddler-model-chat-template.avif"
    width="2008" height="1930"
/>

Finally, if there are any issues with processing the requests, you see an "Issues" button next to the affected agent. Clicking it gives you more info you can use to troubleshoot the problem.

<Figure 
    alt="Issues"
    src="resources/media/using-web-admin-panel/paddler-issues.avif"
    width="1256" height="648"
/>


### Model 

<Figure 
    alt="Model section"
    src="resources/media/using-web-admin-panel/paddler-model.avif"
    width="2938" height="3172"
/>

If you’re trying Paddler for the first time, [load the small Qwen model from the basic cluster guide](docs/starting-out/set-up-a-basic-llm-cluster).
Paddler uses llama.cpp internally, so it supports all models in the GGUF format that llama.cpp supports. 

You can point to a model in three ways: a Hugging Face file URL, a direct download (`http(s)`) URL, or a local file on the agent's machine, for example `agent:///path/to/your/model.gguf`. 
If your model supports vision, you can also provide a multimodal projection file to enable [adding images in conversations](docs/starting-out/using-multimodal-models).

Use the model's [chat template](docs/internals/chat-templates) or supply your own. You can also adjust the [inference parameters](docs/starting-out/inference-parameters) here.

### Prompt

<Figure 
    alt="Prompt section"
    src="resources/media/using-web-admin-panel/paddler-prompt.avif"
    width="3446" height="1992"
/>

Open **Prompt** in one tab and **Dashboard** in another. Send a question and watch the busy slot count change. If the reply never starts, [check the model and the queue](docs/troubleshooting/requests).
