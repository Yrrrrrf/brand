#import "../../../../src/lib.typ": define-template
#import "../../schemas.typ" as s
#import "../../labels.typ": labels

#let corporate-blue = define-template(
  id: "commerce/corporate_blue",
  version: "0.0.1",
  schema: s.object((
    issuer: s.party,
    customer: s.party,
    items: s.items,
    invoice: s.req("object", fields: (
      number: s.string,
      issue_date: s.date,
      due_date: s.date,
      subtotal: s.money,
      tax: s.money,
      total: s.money,
      tax_label: s.optional-string,
    )),
    payment_terms: s.optional-string,
    notes: s.optional-string,
  )),
  render: (kit, data, ctx) => {
    let l = labels(kit)
    [
      #(kit.letterhead)(
        title: l.invoice,
        reference: data.invoice.number,
        subtitle: l.issued
          + ": "
          + (kit.date)(data.invoice.issue_date)
          + " · "
          + l.due
          + ": "
          + (kit.date)(data.invoice.due_date),
      )
      #(kit.party-grid)((
        (title: l.from, party: data.issuer),
        (title: l.bill_to, party: data.customer),
      ))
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
      #(kit.summary)(
        rows: (
          (label: l.subtotal, value: (kit.money)(data.invoice.subtotal)),
          (
            label: data.invoice.at("tax_label", default: l.tax),
            value: (kit.money)(data.invoice.tax),
          ),
        ),
        total: (label: l.total, value: (kit.money)(data.invoice.total)),
      )
      #v((kit.space)())
      #if "payment_terms" in data {
        (kit.note)(title: l.payment_terms, data.payment_terms)
      }
      #if "notes" in data {
        v((kit.space)(multiplier: 0.5))
        (kit.note)(title: l.notes, data.notes)
      }
    ]
  },
)

