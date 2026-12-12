#import "../../../src/lib.typ": load-render, render-job
#import "../templates/listing/sellers-net.typ": sellers-net
#show: render-job.with(
  load-render(path: "/examples/chimera/data/sellers-net.json"),
  template: sellers-net,
)
