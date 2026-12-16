// Some variants are omitted when the original is already smaller in bytes.
fn template(context, props, content) {
  let asset = context.assets.file(props.src);
  let file = props.src.split("/").pop();
  let ext = file.split(".").pop();
  let name = file.split("." + ext)[0];
  let srcset = "";
  for width in [480, 768, 1024, 1440, 1920] {
    if width >= parse_int(props.width) { break; }
    try {
      let url = context.assets.file(`resources/media/responsive/${name}-${width}.${ext}`);
      srcset += `${url} ${width}w, `;
    } catch { }
  }
  srcset += `${asset} ${props.width}w`;
  let loading = if "loading" in props { props.loading } else { "lazy" };
  let style = if "display_width" in props {
    `width: ${props.display_width}px; aspect-ratio: ${props.width} / ${props.height}`
  } else { "" };

  component {
    <img width={props.width} height={props.height} style={style} alt={props.alt}
      loading={loading} srcset={srcset} sizes={props.sizes} src={asset} />
  }
}
