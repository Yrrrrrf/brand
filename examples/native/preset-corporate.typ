#import "../../src/lib.typ": make-brand
#let kit = make-brand(preset: "corporate", identity: (name: "Northstar Studio"))
#show: kit.document.with(meta: (title: "Corporate preset", page_numbers: true))
#(kit.letterhead)(title: "Corporate preset")
#(kit.card)(
  title: "A resolved design system",
)[Cards, type, spacing and tables share this preset.]
#v((kit.space)())
#(kit.data-table)(
  columns: (
    (path: ("name",), label: "Description", kind: "text"),
    (path: ("value",), label: "Amount", kind: "money"),
  ),
  rows: ((name: "Supplied item", value: (amount: "1499.00", currency: "USD")),),
)
