// The demo runs entirely in the browser. The opening snapshot waits for input.
function initializeCluster(root: HTMLElement) {
  const agents = Array.from(
    root.querySelectorAll(".cluster__agent"),
    (node) => {
      const meter = node.querySelector("progress")!;
      return {
        meter,
        label: node.querySelector("span")!,
        initial: meter.value,
        name: node.querySelector("strong")!.textContent,
      };
    },
  );
  const queue = root.querySelector("[data-queue]")!;
  const status = root.querySelector('[role="status"]')!;
  const initialMessage = status.textContent;
  const controls = root.querySelector<HTMLElement>(".cluster__controls")!;
  const [send, reset] = Array.from(controls.querySelectorAll("button"));
  const timers = new Set<number>();
  const limit = 30;
  let waiting = 0;
  let started = false;

  function show(message: string | null) {
    for (const { meter, label } of agents) {
      label.textContent = meter.value + " / " + meter.max + " slots busy";
    }
    queue.textContent = waiting + " / " + limit;
    status.textContent = message;
  }

  function finishLater(agent: (typeof agents)[number], ms: number) {
    const timer = window.setTimeout(() => {
      timers.delete(timer);
      if (waiting > 0) {
        waiting--;
        finishLater(agent, 5000);
        show("A queued request started on " + agent.name + ".");
      } else {
        agent.meter.value--;
        show(
          timers.size
            ? "A slot opened on " + agent.name + "."
            : "All requests finished. All eight slots are free.",
        );
      }
    }, ms);
    timers.add(timer);
  }

  send!.addEventListener("click", () => {
    if (!started) {
      let delay = 4000;
      for (const agent of agents) {
        for (let i = 0; i < agent.initial; i++) {
          finishLater(agent, delay);
          delay += 800;
        }
      }
      started = true;
    }
    const available = agents.find(({ meter }) => meter.value < meter.max);
    if (available) {
      available.meter.value++;
      finishLater(available, 5000);
      show("Request sent to " + available.name + ".");
    } else if (waiting < limit) {
      waiting++;
      show("All slots are busy. Waiting in the queue (" + waiting + ").");
    } else {
      show("Queue full. The balancer rejected this request.");
    }
  });

  reset!.addEventListener("click", () => {
    timers.forEach((timer) => window.clearTimeout(timer));
    timers.clear();
    waiting = 0;
    started = false;
    for (const agent of agents) agent.meter.value = agent.initial;
    show(initialMessage);
  });
  send!.disabled = false;
  reset!.disabled = false;
}

function initializeSimulations() {
  document.querySelectorAll<HTMLElement>(".cluster").forEach(initializeCluster);
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initializeSimulations);
} else {
  initializeSimulations();
}
