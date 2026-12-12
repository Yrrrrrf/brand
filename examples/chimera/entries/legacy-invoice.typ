#import "../../../src/lib.typ": load-input, make-brand, render-document
#import "../adapters/invoice.typ": map-input
#import "../templates/commerce/invoice.typ": invoice
#let mapped = map-input(
  load-input(),
  json("/examples/chimera/data/legacy/config.json"),
)
#let kit = make-brand(..mapped.brand)
#show: render-document.with(
  template: invoice,
  data: mapped.data,
  brand: kit,
  meta: mapped.meta,
)
