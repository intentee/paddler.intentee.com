fn template(context, props, content) {
  context.assets.add("resources/css/page-homepage.css");

  component {
    <LayoutMinimal>
      <div class="homepage">
        <section class="hero">
          <h1>Keep AI on <em>your own servers</em></h1>
          <p>Paddler is an open-source LLM load balancer and serving platform that lets teams run inference and deploy LLMs on their own infrastructure.</p>
          <div class="actions">
            <a href={context.link_to("#docs-initial-page")}>Get Started <span aria-hidden="true">→</span></a>
            <a href={context.link_to("docs/introduction/installation")}>Install <span aria-hidden="true">↓</span></a>
          </div>
        </section>
        <div class="chapters">
          <section>
            <h2>What is it?</h2>
            <p><a href="https://fosdem.org/2026/schedule/event/PD8WGF-from_infrastructure_to_production_a_year_of_self-hosted_llms/">Paddler FOSDEM 2026 talk</a> - From Infrastructure to Production: A Year of Self-Hosted LLMs.</p>
          </section>
          <section>
            <h2>Why?</h2>
            <ul>
              <li>Cost control</li>
              <li>Data privacy</li>
              <li>Reliability</li>
              <li>Extensive model support (uses llama.cpp for inference)</li>
            </ul>
          </section>
          <section>
            <h2>Who made this?</h2>
            <p>This is an open-source project originally started by <a href="https://intentee.com">Intentee</a>.</p>
          </section>
        </div>
      </div>
    </LayoutMinimal>
  }
}
