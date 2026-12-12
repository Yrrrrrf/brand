#import "../../../src/lib.typ": load-render, render-job
#import "../templates/marketing/brochure.typ": brochure
#show: render-job.with(
  load-render(path: "/examples/chimera/data/brochure.json"),
  template: brochure,
)
