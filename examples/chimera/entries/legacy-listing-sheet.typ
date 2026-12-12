#import "../../../src/lib.typ": load-input, make-brand, render-document
#import "../adapters/listing-sheet.typ": map-input
#import "../templates/listing/listing-sheet.typ": listing-sheet
#let mapped = map-input(
  load-input(),
  json("/examples/chimera/data/legacy/config.json"),
)
#let kit = make-brand(..mapped.brand)
#show: render-document.with(
  template: listing-sheet,
  data: mapped.data,
  brand: kit,
  meta: mapped.meta,
)
