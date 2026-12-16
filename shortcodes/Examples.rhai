// Poet emits fenced examples as <pre ...><code> with escaped HTML inside.
// Insert the toolbar without touching the syntax highlighting or code whitespace.
fn template(context, props, content) {
  let blocks = content.split("<pre ");
  let html = blocks.shift();
  for block in blocks {
    let parts = block.split("><code>", 2);
    if parts.len != 2 {
      html += "<pre " + block;
      continue;
    }
    let attrs = parts[0];
    let body = parts[1];
    let label = "Example";
    let action = "Copy";
    let label_attrs = "";

    if attrs.contains("data-meta-label=") {
      label = attrs.split("data-meta-label=\"")[1].split("\"")[0];
    } else if attrs.contains("data-lang=") {
      label = attrs.split("data-lang=\"")[1].split("\"")[0].to_upper();
    } else {
      for method in ["GET", "PUT", "POST", "WebSocket"] {
        let prefix = "Method: " + method + "\nPath: ";
        if body.starts_with(prefix) {
          attrs += ` data-method="${method}"`;
          body = body.sub_string(prefix.len);
          label_attrs = ` class="method"`;
          label = method;
          action = "Copy path";
          break;
        }
      }
    }

    html += `<pre ${attrs}><span class="example-bar"><span${label_attrs}>${label}</span><button type="button" aria-live="polite" disabled>${action}</button></span><code>${body}`;
  }
  html
}
