function enableCopy(pre: HTMLPreElement) {
  const button = pre.querySelector<HTMLButtonElement>(".example-bar button");
  const code = pre.querySelector("code");
  if (!button || !code) return;
  const action = button.textContent;
  button.disabled = false;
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
}

function initializeExamples() {
  document
    .querySelectorAll<HTMLPreElement>(".formatted-text pre")
    .forEach(enableCopy);
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initializeExamples);
} else {
  initializeExamples();
}
