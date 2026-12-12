#import "shared.typ" as s
#let map-input(raw, config) = {
  let financials = (:)
  for key in (
    "sales_price",
    "mortgage_payoff",
    "commission",
    "closing_costs",
    "taxes",
    "repairs",
    "estimated_net",
  ) {
    financials.insert(key, s.exact-money(
      raw.financials.at(key),
      config.currency,
      "financials." + key,
    ))
  }
  s.mapped(
    (
      property_title: raw.property.title,
      financials: financials,
      disclaimer: config.disclaimer,
    ),
    config,
  )
}
