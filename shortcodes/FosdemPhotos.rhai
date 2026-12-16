fn template(context, props, content) {
  context.assets.add("resources/css/component-fosdem.css");
  let recording = "https://video.fosdem.org/2026/ud2120/PD8WGF-from_infrastructure_to_production_a_year_of_self-hosted_llms.mp4";
  let selfie = context.assets.file("resources/media/fosdem/selfie.webp");

  component {
    <div class="fosdem">
      <div class="snapshots">
        <a href={recording + "#t=5"}>
          <img loading="lazy" width="640" height="360" src={context.assets.file("resources/media/fosdem/title.webp")} alt="Our hand-drawn title slide for A Year of Self-Hosted LLMs." />
          <span>Back in Brussels!</span>
        </a>
        <a href={selfie}>
          <ResponsiveImage width="960" height="720"
              sizes="auto, 18rem" src="resources/media/fosdem/selfie.webp" alt="The three of us taking a selfie in the hall at FOSDEM." />
          <span>That’s us!</span>
          <img class="snapshots__heart" loading="lazy" width="400" height="400" src={context.assets.file("resources/media/fosdem/heart.webp")} alt="" />
        </a>
        <a href={recording + "#t=1060"}>
          <img loading="lazy" width="640" height="360" src={context.assets.file("resources/media/fosdem/community.webp")} alt="Four smiling stick figures holding hands beside a door. The slide reads “When you leave this room…”" />
          <span>Thanks for coming!</span>
        </a>
      </div>
      <p class="fosdem__credit">Artwork from our <a href="https://archive.fosdem.org/2026/schedule/event/PD8WGF-from_infrastructure_to_production_a_year_of_self-hosted_llms/">FOSDEM 2026</a> <a href="https://archive.fosdem.org/2026/events/attachments/PD8WGF-from_infrastructure_to_production_a_year_of_self-hosted_llms/slides/267055/yearofsel_ebgmgbz.pdf">talk slides</a> by Mateusz Charytoniuk, Gosia Zagajewska and Luiz Miguel. <a href="https://creativecommons.org/licenses/by/4.0/">CC BY</a>.</p>
    </div>
  }
}
