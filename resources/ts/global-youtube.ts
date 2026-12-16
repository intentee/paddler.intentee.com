// Keep the direct link usable without JavaScript or third-party frames.
function addPlayer(video: HTMLElement) {
  const link = video.querySelector("a");
  if (!link) return;
  const play = document.createElement("button");
  play.type = "button";
  play.className = "control";
  play.textContent = "▶ Play here";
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
  video.prepend(play);
}

function initializeVideos() {
  document.querySelectorAll<HTMLElement>("[data-youtube]").forEach(addPlayer);
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initializeVideos);
} else {
  initializeVideos();
}
