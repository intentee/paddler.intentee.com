fn template(context, props, content) {
  context.assets.add("resources/ts/global-youtube.ts");

  component {
    <div class="video" data-youtube={props.id}>
      <a href={"https://www.youtube.com/watch?v=" + props.id}>{props.title} on YouTube</a>
    </div>
  }
}
