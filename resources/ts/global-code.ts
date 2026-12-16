// Keep the code itself untouched so manual selection and copying still work.
function enhanceExample(pre: HTMLPreElement) {
  const code = pre.querySelector("code");
  if (!code || pre.querySelector(".example-bar")) return;
  const source = code.textContent.trimEnd();
  const endpoint = /^Method: (GET|PUT|POST|WebSocket)\nPath: (\S+)$/.exec(
    source,
  );
  const bar = document.createElement("span");
  bar.className = "example-bar";
  const label = document.createElement("span");
  const language = pre.dataset["lang"];
  label.textContent =
    pre.dataset["metaLabel"] || language?.toUpperCase() || "Example";
  if (endpoint) {
    label.textContent = endpoint[1]!;
    label.className = "method";
    pre.dataset["method"] = endpoint[1]!;
    code.textContent = endpoint[2]!;
  }
  const button = document.createElement("button");
  button.type = "button";
  const action = endpoint ? "Copy path" : "Copy";
  button.textContent = action;
  button.setAttribute("aria-live", "polite");
  let timer: number;
  button.addEventListener("click", async () => {
    try {
      await navigator.clipboard.writeText(code.textContent.trimEnd());
      button.textContent = "Copied!";
    } catch {
      const selection = window.getSelection();
      selection?.selectAllChildren(code);
      button.textContent = "Copy manually";
    }
    window.clearTimeout(timer);
    timer = window.setTimeout(() => {
      button.textContent = action;
    }, 2200);
  });
  bar.append(label, button);
  pre.prepend(bar);
}

document
  .querySelectorAll<HTMLPreElement>(".formatted-text pre")
  .forEach(enhanceExample);
