fn template(context, props, content) {
  context.assets.add("resources/css/component-cluster.css");
  context.assets.add("resources/ts/global-cluster.ts");

  component {
    <section class="cluster" aria-label="Paddler routing simulation">
      <div class="cluster__title">
        <span>🏓 Paddler</span>
        <span>Simulation</span>
      </div>
      <div class="cluster__body">
        <div class="cluster__balancer">
          <div>Inference API <strong>127.0.0.1:8061</strong></div>
          <div>Buffered requests <strong data-queue="">0 / 30</strong></div>
        </div>
        <div class="cluster__agents">
          <div class="cluster__agent">
            <strong>agent-1</strong>
            <span>4 / 4 slots busy</span>
            <progress aria-label="Agent 1 busy slots" max="4" value="4"></progress>
          </div>
          <div class="cluster__agent">
            <strong>agent-2</strong>
            <span>3 / 4 slots busy</span>
            <progress aria-label="Agent 2 busy slots" max="4" value="3"></progress>
          </div>
        </div>
        <p role="status">One slot is free on agent-2. The next request goes there.</p>
        <div class="cluster__controls">
          <small>Try sending two requests quickly. This demo skips queue timeouts.</small>
          <button disabled type="button" class="control control--primary">Send a test request</button>
          <button disabled type="button" class="control">Reset</button>
        </div>
      </div>
    </section>
  }
}
