#import "shared.typ" as s
#let map-input(raw, config) = {
  s.require(
    raw.currency == config.currency,
    "currency",
    "producer currency must agree with trusted configuration",
  )
  s.mapped(
    (
      reference: raw.ref,
      issue_date: raw.date,
      customer: (name: raw.customer),
      items: raw.lines.map(line => (
        description: line.desc,
        quantity: line.qty,
        unit_price: s.exact-money(line.price, config.currency, "lines.price"),
        amount: s.exact-money(line.total, config.currency, "lines.total"),
      )),
      total: s.exact-money(raw.total, config.currency, "total"),
    ),
    config,
  )
}
