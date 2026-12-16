+++
description = "Install Paddler by obtaining its binary from GitHub releases or by building it from source, including hardware acceleration support for CUDA, Metal, and Vulkan."
layout = "LayoutDocumentationPage"
title = "Install Paddler"

[[collection]]
after = "docs/introduction/before-you-begin"
name = "documentation_pages"
parent = "docs/introduction/index"
+++

The same `paddler` command runs the balancer and the agents. Follow this guide for the command line, or see [desktop app installation](docs/desktop-app/installation) for the graphical version.

## Obtaining the Paddler binary

### Download a release

These examples target [Paddler v4.1.0](https://github.com/intentee/paddler/releases/tag/v4.1.0). In [GitHub releases](https://github.com/intentee/paddler/releases), choose the `paddler-bin-` file for your operating system and processor. Files starting with `paddler-gui-bin-` are for the desktop app.

For example, on Linux x86-64 with glibc 2.35 or later, download `paddler-bin-linux-libc2.35-amd64`. From the directory where you saved it, run:

```bash
mkdir -p "$HOME/.local/bin"
install -m 755 paddler-bin-linux-libc2.35-amd64 "$HOME/.local/bin/paddler"
export PATH="$HOME/.local/bin:$PATH"
```

The last command updates `PATH` for this terminal. If your shell doesn't already include that directory, add the same line to your shell's startup file so new terminals can find Paddler too.

### Build from source

To build for your hardware, install [Rust](https://www.rust-lang.org/) (minimum version 1.95.0) and [Node.js](https://nodejs.org/en), then clone the [repository](https://github.com/intentee/paddler) and check out the `v4.1.0` tag. Run the command for your hardware from the root of the repository.

<table>
    <thead>
        <tr>
            <th>Hardware</th>
            <th>Build command</th>
            <th>Binary path</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>CPU</td>
            <td><code>make</code></td>
            <td><code>target/release/paddler</code></td>
        </tr>
        <tr>
            <td>CUDA</td>
            <td><code>make target/cuda/release/paddler</code></td>
            <td><code>target/cuda/release/paddler</code></td>
        </tr>
        <tr>
            <td>Metal</td>
            <td><code>make target/metal/release/paddler</code></td>
            <td><code>target/metal/release/paddler</code></td>
        </tr>
        <tr>
            <td>Vulkan</td>
            <td><code>make target/vulkan/release/paddler</code></td>
            <td><code>target/vulkan/release/paddler</code></td>
        </tr>
    </tbody>
</table>

<Note type="important">
    To build with CUDA, you also need to have the CUDA toolkit installed on your system, and the `nvcc` compiler must be in your `PATH`.
</Note>


#### Need more? 🙂

Start an issue on [GitHub](https://github.com/intentee/paddler/issues).

## Using Paddler

If you built from source, put the binary from the table above in a directory on your `PATH`. Check that the command works in a new terminal:

```bash
paddler --help
```

Once you see the list of commands, [set up a basic LLM cluster](docs/starting-out/set-up-a-basic-llm-cluster) and send your first prompt.
