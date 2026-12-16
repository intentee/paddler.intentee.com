// Keep the current article visible without scrolling the document past an anchor.
function revealCurrentArticle() {
  const link = document.querySelector<HTMLElement>(
    ".documentation-page__menu__link--active",
  );
  const menu = document.querySelector<HTMLElement>(".documentation-page__menu");
  if (!link || !menu || !link.offsetHeight) return;

  const links = link.closest<HTMLElement>(".documentation-page__menu__content");
  const viewport =
    links && links.scrollHeight > links.clientHeight ? links : menu;
  const offset =
    link.getBoundingClientRect().top - viewport.getBoundingClientRect().top;
  if (offset < 0 || offset + link.offsetHeight > viewport.clientHeight) {
    viewport.scrollTop +=
      offset - (viewport.clientHeight - link.offsetHeight) / 2;
  }
}

function initializeArticleMenu() {
  const toggle = document.querySelector<HTMLInputElement>(
    "#documentation-page-menu-toggle",
  );
  toggle?.addEventListener("change", revealCurrentArticle);
  document.addEventListener("keydown", (event) => {
    if (event.key === "Escape" && toggle?.checked) {
      toggle.checked = false;
      toggle.focus();
    }
  });
  revealCurrentArticle();
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initializeArticleMenu);
} else {
  initializeArticleMenu();
}
