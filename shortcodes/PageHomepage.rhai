fn template(context, props, content) {
  context.assets.add("resources/css/page-homepage.css");

  component {
    <LayoutMinimal>
      <div class="homepage">
        <section class="hero">
          <h1>Keep AI on <em>your own servers</em></h1>
          <p>Paddler is an open-source LLM load balancer and serving platform. Your application sends requests to one API, and Paddler distributes them across your servers.</p>
          <div class="actions">
            <a href={context.link_to("#docs-initial-page")}>Get Started <span aria-hidden="true">→</span></a>
            <a href={context.link_to("docs/introduction/installation")}>Install <span aria-hidden="true">↓</span></a>
          </div>
        </section>
        <div class="chapters">
          <section>
            <h2>What is it?</h2>
            <div>
              <p>You can start with one computer. Run a balancer to receive requests and an agent to run your model with llama.cpp. Both come in the same Paddler binary.</p>
              <p>As traffic grows, connect more agents. Each loads its own copy of the model so you can serve more requests at once. The balancer queues requests when all agents are busy.</p>
            </div>
          </section>
          <section>
            <h2>Why?</h2>
            <ul>
              <li><strong>Cost control.</strong> Run inference on hardware you own or rent. You decide how much capacity to pay for.</li>
              <li><strong>Data privacy.</strong> You can keep prompts and responses on your own network.</li>
              <li><strong>Reliability.</strong> Test model updates before you roll them out to your users.</li>
              <li><strong>Extensive model support.</strong> Choose from the GGUF models supported by the version of llama.cpp built into Paddler.</li>
            </ul>
          </section>
          <section>
            <h2>Paddler or Mist?</h2>
            <div>
              <p>Choose Paddler if you want to run a wide range of models on CPUs or GPUs, or balance requests across several servers.</p>
              <p>Running Qwen4-35B-A3B on a GeForce RTX 50 Series or RTX PRO Blackwell GPU? We built <a class="mist" href="https://mist.intentee.com/">Mist</a> for that setup. It’s tuned for high throughput when you run many requests in parallel on a single GPU.</p>
              <p><a class="benchmarks" href="https://mist.intentee.com/#benchmarks">See Mist’s benchmarks ↗</a></p>
            </div>
          </section>
          <section>
            <h2>Who made this?</h2>
            <div>
              <p>This is an open-source project originally started by <a href="https://intentee.com">Intentee</a>.</p>
              <p>Watch our <a href="https://fosdem.org/2026/schedule/event/PD8WGF-from_infrastructure_to_production_a_year_of_self-hosted_llms/">Paddler FOSDEM 2026 talk</a> — <em>From Infrastructure to Production: A Year of Self-Hosted LLMs.</em></p>
            </div>
          </section>
        </div>
      </div>
    </LayoutMinimal>
  }
}
