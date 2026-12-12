#import "../../../src/lib.typ": load-render, render-job
#import "../templates/commerce/invoice.typ": invoice
#show: render-job.with(
  load-render(path: "/examples/chimera/data/invoice.json"),
  template: invoice,
)
