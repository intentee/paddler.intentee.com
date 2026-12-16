fn template(context, props, content) {
  let asset_path = context.assets.file(props.src);
  let display_width = if "display_width" in props { props.display_width } else { props.width };
  let loading = if "loading" in props { props.loading } else { "lazy" };

  component {
    <figure>
      <a href={asset_path} target="_blank"><ResponsiveImage
        width={props.width}
        height={props.height}
        display_width={display_width}
        alt={props.alt}
        loading={loading}
        sizes="(width < 900px) min(92vw, 42rem), (width < 1200px) min(88vw - 16rem, 44rem), 44rem"
        src={props.src}
      /></a>
      <figcaption>{props.alt}</figcaption>
    </figure>
  }
}
