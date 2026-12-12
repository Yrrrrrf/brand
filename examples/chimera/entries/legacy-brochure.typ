#import "../../../src/lib.typ": load-input, make-brand, render-document
#import "../adapters/brochure.typ": map-input
#import "../templates/marketing/brochure.typ": brochure
#let mapped = map-input(
  load-input(),
  json("/examples/chimera/data/legacy/config.json"),
)
#let kit = make-brand(..mapped.brand)
#show: render-document.with(
  template: brochure,
  data: mapped.data,
  brand: kit,
  meta: mapped.meta,
)
