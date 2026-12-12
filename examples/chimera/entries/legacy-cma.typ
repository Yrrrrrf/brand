#import "../../../src/lib.typ": load-input, make-brand, render-document
#import "../adapters/cma.typ": map-input
#import "../templates/listing/cma.typ": cma
#let mapped = map-input(
  load-input(),
  json("/examples/chimera/data/legacy/config.json"),
)
#let kit = make-brand(..mapped.brand)
#show: render-document.with(
  template: cma,
  data: mapped.data,
  brand: kit,
  meta: mapped.meta,
)
