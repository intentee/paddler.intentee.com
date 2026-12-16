fn template(context, props, content) {
  context.assets.add("resources/css/page-homepage.css");

  let watercolor = context.assets.file("resources/media/paddler-watercolor.webp");
  let medium = context.assets.file("resources/media/paddler-watercolor-800.webp");
  let srcset = `${medium} 800w, ${watercolor} 1312w`;
  try {
    let small = context.assets.file("resources/media/responsive/paddler-watercolor-480.webp");
    srcset = `${small} 480w, ` + srcset;
  } catch { }

  component {
    <LayoutMinimal>
      <div class="homepage">
        <section class="hero">
          <div>
            <h1>Run and scale LLMs <em>on your own hardware.</em></h1>
            <p>Paddler is an open-source LLM inference server and load balancer. It runs GGUF models on CPUs and GPUs using built-in llama.cpp.</p>
            <p>Start on a single computer. As your application grows, add more machines to handle more requests at once. Your application keeps using the same API.</p>
            <div class="actions">
              <a class="control control--primary" href={context.link_to("docs/introduction/installation")}>Install Paddler <span aria-hidden="true">↓</span></a>
              <a class="control" href={context.link_to("#docs-initial-page")}>Read the docs <span aria-hidden="true">→</span></a>
            </div>
          </div>
          <div class="hero__art">
            <img class="watercolor" fetchpriority="high"
              srcset={srcset}
              sizes="(max-width: 940px) min(92vw, 37rem), min(44vw, 34rem)"
              width="1312" height="1199" src={watercolor} alt="A lone paddler in a raspberry canoe on a still lake at dawn." />
            <img class="hero__mascot" width="145" height="291" alt="" src={context.assets.file("resources/media/fosdem/mascot.png")} />
          </div>
        </section>
        <section class="chapter routing">
          <div class="formatted-text">
            <h2>How does it work?</h2>
            <p>One binary runs the whole cluster. Start the <strong>balancer</strong> to receive requests from your application. Run an <strong>agent</strong> on each machine that will serve the model. Together they form a cluster.</p>
            <p>Each agent loads its own copy of the model. A <strong>slot</strong> handles one request at a time. In this simulation, seven of the eight slots start out busy. The next request goes to the second agent. Once all eight slots are busy, additional requests can wait in the queue.</p>
            <p><a href={context.link_to("docs/internals/how-paddler-works")}>Follow a request through Paddler →</a></p>
          </div>
          <ClusterDemo />
        </section>
        <figure class="dashboard">
          <a href={context.link_to("docs/starting-out/using-web-admin-panel")}>
            <ResponsiveImage width="2316" height="773" sizes="auto, min(92vw, 69.5rem)"
              src="resources/media/using-web-admin-panel/paddler-dashboard.avif" alt="Explore the Paddler dashboard, with agent status, model and queue information." />
            <span>Explore the web admin panel →</span>
          </a>
        </figure>
        <section class="chapter">
          <h2>Try it locally</h2>
          <div class="formatted-text">
            <p>After you <a href={context.link_to("docs/introduction/installation")}>install Paddler</a>, open two terminals. Start the balancer with the web admin panel in the first.</p>
            <pre data-meta-label="Terminal 1"><code>paddler balancer --web-admin-panel-addr 127.0.0.1:8062</code></pre>
            <p>Start an agent with two slots in the second.</p>
            <pre data-meta-label="Terminal 2"><code>paddler agent --management-addr 127.0.0.1:8060 --slots 2 --name my-agent</code></pre>
            <p>Open the panel at <code>http://127.0.0.1:8062</code>. You should see <code>my-agent</code> on the Dashboard.</p>
            <p><a href={context.link_to("docs/starting-out/set-up-a-basic-llm-cluster") + "#loading-a-model"}>Load a model and send your first prompt →</a></p>
          </div>
        </section>
        <section class="chapter">
          <h2>Why Paddler?</h2>
          <div class="formatted-text">
            <p>You decide where prompts and responses go, when to roll out a model and how much capacity to pay for. You can keep inference on your own network and test a new model in a separate cluster before your users see it.</p>
            <p>Choose any GGUF model supported by the version of llama.cpp built into Paddler. When traffic grows, <a href={context.link_to("docs/starting-out/going-beyond-a-single-device")}>add another machine</a> without changing your application.</p>
          </div>
        </section>
        <section class="chapter">
          <h2>Paddler or Mist?</h2>
          <div class="formatted-text">
            <p>Choose Paddler if you want to switch between models, run on CPUs or GPUs, or balance requests across servers.</p>
            <p>Running Qwen4-35B-A3B on a GeForce RTX 50 Series or RTX PRO Blackwell GPU? We built <a href="https://mist.intentee.com/">Mist</a> for that specific setup. It’s tuned for high throughput when you run many requests in parallel on a single GPU.</p>
            <p><a href="https://mist.intentee.com/#benchmarks">See Mist’s benchmarks ↗</a></p>
          </div>
        </section>
        <section class="people">
          <h2>Hello from the people behind Paddler 👋</h2>
          <div class="formatted-text">
            <p>We started Paddler at <a href="https://intentee.com/">Intentee</a> because we needed a way to run language models on our own infrastructure.</p>
            <p>We brought Paddler to <a href="https://archive.fosdem.org/2025/schedule/event/fosdem-2025-4590-self-hosted-llms-at-a-scale-with-paddler/">FOSDEM in 2025</a>. <a href="https://archive.fosdem.org/2026/schedule/event/PD8WGF-from_infrastructure_to_production_a_year_of_self-hosted_llms/">A year later</a>, we came back to share what we’d learned from running it in production and from the people who tried it, broke it and told us about it.</p>
            <p>To everyone who trusted a little open-source project like ours with their production workloads, thank you. We take that seriously.</p>
          </div>
          <FosdemPhotos />
          <h3>What are you running Paddler on?</h3>
          <p>We’d love to hear what works on your hardware and what we could improve.</p>
          <div class="actions">
            <a class="control" href="https://discord.gg/92x3Z8a4gj">Join us on Discord ↗</a>
            <a href="https://github.com/intentee/paddler">Contribute on GitHub</a>
            <a href="https://github.com/intentee/paddler/issues">Report an issue</a>
            <a href={context.link_to("community")}>Meet the community →</a>
          </div>
        </section>
      </div>
    </LayoutMinimal>
  }
}
