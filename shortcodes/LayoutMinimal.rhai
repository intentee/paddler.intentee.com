// Poet preloads every font referenced by a stylesheet. The browser can
// request captions and body italics on demand where they are actually used.
fn page_assets(tags) {
  let result = "";
  for tag in tags.split(">") {
    if tag == "" { continue; }
    if tag.starts_with("<link rel=\"preload\"") &&
        (tag.contains("/caveat-") || tag.contains("/inter-latin-wght-italic_")) {
      continue;
    }
    result += tag + ">";
  }
  result
}

fn template(context, props, content) {
  context.assets.add("resources/css/layout-minimal.css");

  if context.is_current_page("index") || context.belongs_to("documentation_pages") || context.belongs_to("api_pages") {
    context.assets.add("resources/ts/global-code.ts");
  }

  if context.is_watching {
    context.assets.add("resources/ts/global-live-reload.ts");
  }

  component {
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <link rel="canonical" href={context.reference.canonical_link}>
        <link rel="icon" href={context.assets.file("resources/media/favicon.svg")}>

        <meta charset="UTF-8">
        <meta name="description" content={if context.front_matter.description.is_empty() {
          "Run GGUF models on your own CPUs and GPUs with Paddler, an open-source LLM inference server and load balancer."
        } else {
          context.front_matter.description
        }}>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta property="og:image" content={context.assets.file("resources/media/og-image.png")}>
        <meta property="og:type" content="website">
        <meta property="og:url" content={context.reference.canonical_link}>

        <title>{
          let base_title = "Paddler";

          if context.front_matter.title.is_empty() {
            base_title
          } else {
            `${context.front_matter.title} - ${base_title}`
          }
        }</title>
        {page_assets(context.assets.render())}
      </head>
      <body>
        <div class="page">
          <nav class="page-navigation" aria-label="Main">
            <div class="page-navigation__track">
              <a class="page-navigation__link page-navigation__link--site-name" href={context.link_to("index")}>
                Paddler <span aria-hidden="true">🏓</span>
              </a>
              <a
                class={clsx(#{
                  "page-navigation__link": true,
                  "page-navigation__link--active": context.belongs_to("documentation_pages"),
                })}
                href={context.link_to("#docs-initial-page")}
              >
                Docs
              </a>
              <a
                class={clsx(#{
                  "page-navigation__link": true,
                  "page-navigation__link--active": context.belongs_to("api_pages"),
                })}
                href={context.link_to("#api-initial-page")}
              >
                API
              </a>
              <a
                class={clsx(#{
                  "page-navigation__link": true,
                  "page-navigation__link--active": context.is_current_page("community"),
                })}
                href={context.link_to("community")}
              >
                Community
              </a>
              <a
                class={clsx(#{
                  "page-navigation__link": true,
                  "page-navigation__link--active": context.is_current_page("businesses"),
                })}
                href={context.link_to("businesses")}
              >
                Businesses
              </a>
            </div>
            <a
              class="page-navigation__link"
              href="https://github.com/intentee/paddler"
              target="_blank"
            >
              <img width="24" height="24" alt="GitHub" src={context.assets.file("resources/media/logo-github.svg")}><span aria-hidden="true">GitHub ↗</span>
            </a>
          </nav>
          <main class="page-main">
            <Examples>{content}</Examples>
          </main>
          <footer class="page-footer">
            <p>
              Made with ❤️ by <a href="https://intentee.com" target="_blank">Intentee</a> and contributors.
            </p>
            <div class="page-footer__links">
              <a
                href="https://bsky.app/profile/intentee.bsky.social"
                target="_blank"
              >
                <img width="568" height="501" alt="Bluesky" src={context.assets.file("resources/media/logo-bluesky.svg")}>
              </a>
              <a
                href="https://discord.gg/92x3Z8a4gj"
                target="_blank"
              >
                <img width="1266" height="960" alt="Discord" src={context.assets.file("resources/media/logo-discord.svg")}>
              </a>
              <a
                href="https://www.linkedin.com/company/intentee"
                target="_blank"
              >
                <img width="800" height="800" alt="LinkedIn" src={context.assets.file("resources/media/logo-linkedin.svg")}>
              </a>
              <a
                href="https://x.com/intentee"
                target="_blank"
              >
                <img width="1200" height="1227" alt="X" src={context.assets.file("resources/media/logo-x.svg")}>
              </a>
              <a
                href="https://www.youtube.com/@intentee"
                target="_blank"
              >
                <img width="1184" height="817" alt="YouTube" src={context.assets.file("resources/media/logo-yt.svg")}>
              </a>
            </div>
          </footer>
        </div>
      </body>
    </html>
  }
}
