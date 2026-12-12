#import "../../../../src/lib.typ": define-template
#import "../../schemas.typ" as s
#import "../../labels.typ": labels

#let sellers-net = define-template(
  id: "listing/sellers-net",
  version: "0.0.1",
  schema: s.object((
    property_title: s.string,
    disclaimer: s.string,
    financials: s.req("object", fields: (
      sales_price: s.money,
      mortgage_payoff: s.money,
      commission: s.money,
      closing_costs: s.money,
      taxes: s.money,
      repairs: s.money,
      estimated_net: s.money,
    )),
  )),
  render: (kit, data, ctx) => {
    let l = labels(kit)
    let expenses = (
      "mortgage_payoff",
      "commission",
      "closing_costs",
      "taxes",
      "repairs",
    ).map(key => (label: l.at(key), amount: data.financials.at(key)))
    [
      #(kit.letterhead)(title: l.net_sheet, subtitle: data.property_title)
      #(kit.metric)(l.sales_price, (kit.money)(data.financials.sales_price))
      #v((kit.space)())
      #(kit.data-table)(
        columns: (
          s.column("label", l.description, width: 3fr),
          s.column("amount", l.amount, kind: "money"),
        ),
        rows: expenses,
      )
      #v((kit.space)())
      #(kit.summary)(rows: (), total: (
        label: l.estimated_net,
        value: (kit.money)(data.financials.estimated_net),
      ))
      #v((kit.space)())
      #(kit.note)(title: l.estimate, data.disclaimer)
    ]
  },
)

