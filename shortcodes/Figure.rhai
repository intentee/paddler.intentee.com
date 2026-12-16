fn template(context, props, content) {
  let asset_path = context.assets.file(props.src);
  let loading = if "loading" in props { props.loading } else { "lazy" };

  component {
    <figure>
      <a href={asset_path} target="_blank"><img
        width={props.width}
        height={props.height}
        alt={props.alt}
        loading={loading}
        src={asset_path}
      /></a>
      <figcaption>{props.alt}</figcaption>
    </figure>
  }
}
