#import "../../../../src/lib.typ": define-template
#import "../../schemas.typ" as s
#import "../../labels.typ": labels

#let invoice = define-template(
  id: "commerce/invoice",
  version: "0.0.1",
  schema: s.object((
    reference: s.string,
    issue_date: s.date,
    customer: s.party,
    items: s.items,
    total: s.money,
  )),
  render: (kit, data, ctx) => {
    let l = labels(kit)
    [
      #(kit.letterhead)(title: l.invoice, reference: data.reference, date: (
        kit.date
      )(data.issue_date))
      #(kit.party)(data.customer, title: l.customer)
      #v((kit.space)())
      #(kit.data-table)(
        columns: (
          s.column("description", l.description, width: 3fr),
          s.column("quantity", l.quantity, kind: "number"),
          s.column("unit_price", l.unit_price, kind: "money"),
          s.column("amount", l.amount, kind: "money"),
        ),
        rows: data.items,
        empty: "error",
      )
      #v((kit.space)())
      #(kit.summary)(rows: (), total: (
        label: l.total,
        value: (kit.money)(data.total),
      ))
    ]
  },
)

