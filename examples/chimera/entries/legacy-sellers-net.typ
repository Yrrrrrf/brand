#import "../../../src/lib.typ": load-input, make-brand, render-document
#import "../adapters/sellers-net.typ": map-input
#import "../templates/listing/sellers-net.typ": sellers-net
#let mapped = map-input(
  load-input(),
  json("/examples/chimera/data/legacy/config.json"),
)
#let kit = make-brand(..mapped.brand)
#show: render-document.with(
  template: sellers-net,
  data: mapped.data,
  brand: kit,
  meta: mapped.meta,
)
