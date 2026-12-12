#import "../../../src/lib.typ": load-render, render-job
#import "../templates/listing/cma.typ": cma
#show: render-job.with(
  load-render(path: "/examples/chimera/data/cma.json"),
  template: cma,
)
