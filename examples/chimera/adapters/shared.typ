// Consumer compatibility policy, deliberately outside the Brand engine.
#let require(condition, path, message) = assert(
  condition,
  message: "BRAND_ADAPTER_INVALID at " + path + ": " + message,
)
#let closed(value, keys, path) = {
  require(type(value) == dictionary, path, "expected object")
  for key in value.keys() {
    require(key in keys, path + "." + key, "unsupported configuration")
  }
}
#let exact-money(value, currency, path) = {
  require(
    currency in ("USD", "MXN", "EUR", "GBP", "CAD"),
    path,
    "configure an explicit supported ISO currency",
  )
  let amount = if type(value) == str { value } else {
    closed(value, ("currency_symbol", "formatted_amount"), path)
    require(
      "formatted_amount" in value and type(value.formatted_amount) == str,
      path,
      "expected exact formatted decimal text; floats are rejected",
    )
    value.formatted_amount
  }
  require(
    amount.match(
      regex("^-?(0|[1-9][0-9]*|[1-9][0-9]{0,2}(,[0-9]{3})+)\.[0-9]{2}$"),
    )
      != none,
    path,
    "expected exact two-decimal text with optional validated comma grouping",
  )
  (amount: amount.replace(",", ""), currency: currency)
}
#let party(value, billing: false) = {
  let address = if billing { value.billing_address } else { value.address }
  let lines = (address.street, address.city + ", " + address.country)
  if "tax_id" in value { lines.push("Tax ID: " + value.tax_id) }
  (
    name: value.name,
    lines: lines,
    ..if "email" in value { (email: value.email) } else { (:) },
  )
}
#let person(value) = (
  name: value.name,
  ..if "title" in value { (role: value.title) } else { (:) },
  ..if "email" in value { (email: value.email) } else { (:) },
  ..if "phone" in value { (phone: value.phone) } else { (:) },
  ..if "license" in value { (lines: ("License: " + value.license,)) } else {
    (:)
  },
)
#let with-asset(value, field, old-path, binding, config) = {
  if old-path == "" or old-path == none { return value }
  require(
    binding in config.bindings,
    "bindings." + binding,
    "host must stage the source media and supply a logical ID",
  )
  let id = config.bindings.at(binding)
  require(id in config.assets, "assets." + id, "staged asset is missing")
  value.insert(field, id)
  value
}
#let facts(value, keys) = keys.map(((key, label, suffix)) => (
  label: label,
  value: str(value.at(key)) + suffix,
))
#let mapped(data, config, identity: none, tokens: (:), watermark: none) = {
  closed(
    config,
    (
      "currency",
      "identity",
      "assets",
      "bindings",
      "locale",
      "title",
      "specification_order",
      "feature_vocabulary",
      "disclaimer",
      "watermark_text",
    ),
    "config",
  )
  (
    data: data,
    brand: (
      identity: if identity == none { config.identity } else { identity },
      assets: config.assets,
      locale: config.locale,
      tokens: tokens,
    ),
    meta: (title: config.title, page_numbers: true, watermark: watermark),
  )
}
