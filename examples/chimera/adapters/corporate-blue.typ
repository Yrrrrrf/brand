#import "shared.typ" as s
#let map-input(raw, config) = {
  s.require(
    raw.invoice.currency == config.currency,
    "invoice.currency",
    "producer currency must agree with trusted configuration",
  )
  let tokens = (:)
  let source = raw.at("template_config", default: (:))
  s.closed(source, ("branding", "layout"), "template_config")
  if "branding" in source {
    s.closed(source.branding, ("primaryColor",), "template_config.branding")
    let color = source.branding.primaryColor
    s.require(
      type(color) == str and color.match(regex("^#[0-9A-Fa-f]{6}$")) != none,
      "template_config.branding.primaryColor",
      "expected #RRGGBB",
    )
    tokens.insert("colors", (primary: rgb(color)))
  }
  if "layout" in source {
    s.closed(source.layout, ("pageSize",), "template_config.layout")
    s.require(
      source.layout.pageSize in ("a4", "us-letter", "a5"),
      "template_config.layout.pageSize",
      "unsupported paper",
    )
    tokens.insert("page", (paper: source.layout.pageSize))
  }
  let invoice = (
    number: raw.invoice.number,
    issue_date: raw.invoice.issue_date,
    due_date: raw.invoice.due_date,
  )
  for key in ("subtotal", "tax", "total") {
    invoice.insert(key, s.exact-money(
      raw.invoice.at(key),
      config.currency,
      "invoice." + key,
    ))
  }
  if "tax_label" in raw.invoice {
    invoice.insert("tax_label", raw.invoice.tax_label)
  }
  let data = (
    issuer: s.party(raw.company),
    customer: s.party(raw.customer, billing: true),
    invoice: invoice,
    items: raw.line_items.map(item => (
      description: item.description,
      quantity: item.quantity,
      unit_price: s.exact-money(
        item.unit_price,
        config.currency,
        "line_items.unit_price",
      ),
      amount: s.exact-money(item.amount, config.currency, "line_items.amount"),
    )),
  )
  for key in ("payment_terms", "notes") {
    if key in raw { data.insert(key, raw.at(key)) }
  }
  let identity = s.with-asset(
    (name: raw.company.name),
    "logo_asset",
    raw.company.at("logo_url", default: ""),
    "logo",
    config,
  )
  s.mapped(data, config, identity: identity, tokens: tokens)
}
