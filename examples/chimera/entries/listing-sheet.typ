#import "../../../src/lib.typ": load-render, render-job
#import "../templates/listing/listing-sheet.typ": listing-sheet
#show: render-job.with(
  load-render(path: "/examples/chimera/data/listing-sheet.json"),
  template: listing-sheet,
)
