#import "../../../src/lib.typ": load-render, render-job
#import "../templates/commerce/corporate-blue.typ": corporate-blue
#show: render-job.with(
  load-render(path: "/examples/chimera/data/corporate-blue.json"),
  template: corporate-blue,
)
