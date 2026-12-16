fn template(context, props, content) {
  context.assets.add("resources/css/page-community.css");
  component {
    <LayoutMinimal>
      <article class="community">
        <header>
          <div>
            <h1>{context.front_matter.title}</h1>
            <p>We started Paddler at <a href="https://intentee.com/">Intentee</a> to run language models on our own hardware. Since then, people have tried it on machines we don’t own, sent us bug reports and helped us make it work in more places.</p>
          </div>
          <figure>
            <ResponsiveImage width="720" height="540" loading="eager"
              sizes="(width < 700px) 18rem, min(28vw, 18rem)" src="resources/media/fosdem/pin.webp" alt="A pin with the smiling Paddler mascot on its Intentee backing card." />
            <figcaption>We brought pins to FOSDEM!</figcaption>
          </figure>
        </header>
        <div class="formatted-text">{content}</div>
        <FosdemPhotos />
      </article>
    </LayoutMinimal>
  }
}
