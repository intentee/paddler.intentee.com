// Keep the direct link usable without JavaScript or third-party frames.
function addPlayer(video: HTMLElement) {
  const link = video.querySelector("a");
  const play = video.querySelector("button");
  if (!link || !play) return;
  play.disabled = false;
  play.addEventListener("click", () => {
    const frame = document.createElement("iframe");
    frame.title = link.textContent;
    frame.allow = "autoplay; encrypted-media; picture-in-picture";
    frame.allowFullscreen = true;
    frame.src =
      "https://www.youtube-nocookie.com/embed/" +
      video.dataset["youtube"] +
      "?autoplay=1";
    play.replaceWith(frame);
    frame.focus();
  });
}

function initializeVideos() {
  document.querySelectorAll<HTMLElement>("[data-youtube]").forEach(addPlayer);
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initializeVideos);
} else {
  initializeVideos();
}
