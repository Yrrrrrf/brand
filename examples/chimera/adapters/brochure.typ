#import "shared.typ" as s
#let map-input(raw, config) = {
  s.closed(raw.specs, config.specification_order.map(v => v.key), "specs")
  let specifications = config.specification_order.map(v => (
    label: v.label,
    value: raw.specs.at(v.key),
  ))
  let data = (
    title: raw.title,
    sku: raw.sku,
    specifications: specifications,
    price: s.exact-money(raw.price, config.currency, "price"),
  )
  data = s.with-asset(
    data,
    "product_asset",
    raw.at("image", default: ""),
    "product",
    config,
  )
  s.mapped(data, config)
}
