+++
description = "Check the local ports and tools for your first Paddler cluster."
layout = "LayoutDocumentationPage"
title = "Before you begin"

[[collection]]
after = "docs/introduction/why-paddler"
name = "documentation_pages"
parent = "docs/introduction/index"
+++

For your first prompt, you'll run two processes on one computer. You can use a CPU. If you prefer a graphical interface, [install the desktop app](docs/desktop-app/installation).

## What you'll need

- A terminal where you can run the `paddler` command. You only need [Git](https://git-scm.com/doc) if you build from source.
- An internet connection for the first model download from Hugging Face. You can also [load a local GGUF file](docs/starting-out/loading-models-and-models-cache).
- Three free local ports. The examples use `8061` for requests, `8060` for management and `8062` for the optional web admin panel.

The address `127.0.0.1` keeps this first cluster on your computer. [Install Paddler](docs/introduction/installation) to get started.
