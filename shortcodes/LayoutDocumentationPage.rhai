fn render_menu(context, node, level, nested) {
  switch level {
    0 => component {
      <div class="documentation-page__menu__section">
        <div class="documentation-page__menu__section__title">
          {node.reference.front_matter.title}
        </div>
        <div class="documentation-page__menu__section__content">
          {nested}
        </div>
      </div>
    },
    _ => component {
      <a
        class={clsx(#{
          "documentation-page__menu__link": true,
          "documentation-page__menu__link--active": context.is_current_page(node.reference.basename),
        })}
        href={context.link_to(node.reference.basename)}
      >
        {node.reference.front_matter.title}
      </a>
    }
  }
}

fn template(context, props, content) {
  context.assets.add("resources/css/layout-documentation-page.css");
  context.assets.add("resources/ts/global-scroll-into-view.ts");

  let menu_hierarchy = context.primary_collection.hierarchy;

  component {
    <LayoutMinimal>
      <div class="documentation-page">
        <nav class="documentation-page__menu" aria-label="Articles">
          <input id="documentation-page-menu-toggle" type="checkbox">
          <label
            class="documentation-page__menu__title"
            for="documentation-page-menu-toggle"
          >Menu</label>
          <div class="documentation-page__menu__content">
            {render_hierarchy(
              menu_hierarchy,
              render_menu.curry(context)
            )}
          </div>
        </nav>
        <nav class="documentation-page__toc" aria-label="On this page">
          <div class={clsx(#{
            "documentation-page__toc__content": true,
            "documentation-page__toc__content--empty": context.table_of_contents.headings.is_empty(),
          })}>{if !context.table_of_contents.headings.is_empty() {
            component {
              <div class="documentation-page__toc__title">
                On this page
              </div>
              <div class="documentation-page__toc__link-list">{
                let rendered = [];

                for heading in context.table_of_contents.headings {
                  if heading.depth == 2 || (heading.depth == 3 && context.reference.basename == "docs/starting-out/inference-parameters") {
                    rendered.push(component {
                      <a
                        class="documentation-page__toc__link-list__link"
                        href={`#${heading.id}`}
                      >
                        {heading.content}
                      </a>
                    });
                  }
                }

                rendered
              }</div>
            }
          }}</div>
        </nav>
        <div class="documentation-page__content">
          <div class="formatted-text">
            <h1>
              {context.front_matter.title}
            </h1>
            {content}
          </div>
          <p class="article-feedback">Have a question? <a href="https://discord.gg/92x3Z8a4gj">Ask us on Discord</a> or <a href={`https://github.com/intentee/paddler.intentee.com/edit/master/content/${context.reference.basename}.md`}>suggest an edit on GitHub</a>.</p>
          <div class="documentation-page__related-pages">
            {
              let prev = menu_hierarchy.before(context.reference.basename);

              if prev != () {
                component {
                  <a
                    class="documentation-page__related-pages__link documentation-page__related-pages__link--prev"
                    href={prev.canonical_link}
                  >
                    <span class="documentation-page__related-pages__link__text">{prev.front_matter.title}</span>
                  </a>
                }
              }
            }
            {
              let next = menu_hierarchy.after(context.reference.basename);

              if next != () {
                component {
                  <a
                    class="documentation-page__related-pages__link documentation-page__related-pages__link--next"
                    href={next.canonical_link}
                  >
                    <span class="documentation-page__related-pages__link__text">{next.front_matter.title}</span>
                  </a>
                }
              }
            }
          </div>
        </div>
      </div>
    </LayoutMinimal>
  }
}
