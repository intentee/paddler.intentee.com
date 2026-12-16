+++
description = "Start a cluster on your machine or join an existing one as an agent through Paddler's desktop app"
layout = "LayoutDocumentationPage"
title = "Using the desktop app"

[[collection]]
after = "docs/desktop-app/installation"
name = "documentation_pages"
parent = "docs/desktop-app/index"
+++

One person starts the cluster and chooses the model. Other people on the same network can join as agents to run inference on their computers. You can also run both roles on one computer.

## Starting the desktop application

Right after running the desktop application binary (see [desktop app installation guide](docs/desktop-app/installation) for more information on installing and running it depending on your operating system), you will see the home screen with two options:
1. `Start a cluster` (for users who wish to be cluster managers and will make their machines available to run the cluster)
2. `Join a cluster` (for users who wish to join the cluster with their computers as agents).

<Figure 
    alt="The home screen of Paddler's desktop application"
    src="resources/media/desktop-app/home-screen.avif"
/>

## Running the cluster

To start the cluster on your machine, click the "Start a cluster" button on the app's home screen. This will show you a quick form to configure the cluster before starting it.

<Figure 
    alt="Form to set up and start the cluster"
    src="resources/media/desktop-app/start-a-cluster-view.avif"
/>

The app suggests your local network address and three different ports. Use the suggested ports if they're free.

- **Cluster address** (port `8060`). Share this address with the people joining as agents. It connects them to the management service.
- **Inference address** (port `8061`). Applications send prompts here. Agents don't need this address to join.
- **Web admin panel** (optional, port `8062`). Enable this to [manage models and test prompts in your browser](docs/starting-out/using-web-admin-panel).

Finally, **select a model**. Paddler's desktop application comes with a few model presets you can select from the dropdown. If you want to use another model, you can do so after starting the web admin panel. Just select the "Apply a model later" checkbox and make sure you start the cluster with the web admin panel enabled - you will need to use the panel to provide the model path.

Next, submit the form.

## Monitoring the cluster

After the initial configuration is submitted, you will be able to monitor your cluster.

<Figure 
    alt="View to manage and monitor the cluster"
    src="resources/media/desktop-app/your-cluster-view.avif"
/>

On this view, you can easily copy the cluster address (just click the "Copy address" button) and share it with your team members from your network whom you want to invite to the cluster as agents (for example, by sending the cluster IP address and port over Slack or other apps) - this is the only piece of information they need to join your cluster.

Next, if you enabled the web admin panel, you will also see the button to easily open it in the web browser (so that you never need to memorize the IP address or ports).

Finally, you can manage the cluster. You can stop it, and once other people join as agents, you will also see the list of the agents on this view.

## Joining as an agent

To join the cluster as an agent, click the "Join a cluster" button from the home screen. From there, you will see a short form with just a few inputs.

<Figure 
    alt="Join a cluster as an agent"
    src="resources/media/desktop-app/join-a-cluster.avif"
/>

First, provide the IP address and port of the cluster you wish to join. You should receive it from the person in your network who is responsible for setting up the cluster.

To try this on one computer, leave the cluster manager open and launch a second instance of the desktop app. Choose **Join a cluster** in that instance and paste the address you copied from the manager. You can also [start a CLI agent](docs/starting-out/set-up-a-basic-llm-cluster) with that management address.

You can name your agent. This name will be visible to the person running the cluster.

Choose how many requests your computer can handle at once. Each slot handles one request. Start with a small number, such as four, and [test it with your workload](docs/best-practices/how-to-handle-the-load).

## Viewing your agent details

<Figure 
    alt="View to monitor your agent"
    src="resources/media/desktop-app/your-agent-view.avif"
/>

Once you start your agent, you will see a very simple view with the basic details:
the status of your agent and the model it is running. The model depends on the choice made by the cluster manager. Alternatively, you can see that no model is selected yet, or a progress bar if the model is being downloaded.


Once the model has loaded, the cluster manager can open the web admin panel and send a question in **Prompt**. If the panel is disabled, [send a request to the inference address](docs/starting-out/generating-tokens-and-embeddings) instead. Replace `127.0.0.1:8061` in the example with the manager’s **inference address**. The cluster address is for agents.

Use the disconnect button to leave the cluster.
