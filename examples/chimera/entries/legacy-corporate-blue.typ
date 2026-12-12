#import "../../../src/lib.typ": load-input, make-brand, render-document
#import "../adapters/corporate-blue.typ": map-input
#import "../templates/commerce/corporate-blue.typ": corporate-blue
#let mapped = map-input(
  load-input(),
  json("/examples/chimera/data/legacy/config-mxn.json"),
)
#let kit = make-brand(..mapped.brand)
#show: render-document.with(
  template: corporate-blue,
  data: mapped.data,
  brand: kit,
  meta: mapped.meta,
)
