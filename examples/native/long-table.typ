#import "../../src/lib.typ": make-brand
#let kit = make-brand(identity: (name: "Northstar Studio"))
#show: kit.document.with(meta: (
  title: "Repeated table headers",
  page_numbers: true,
))
#(kit.heading)[A table that continues]
#let rows = range(1, 221).map(n => (
  reference: "ROW-" + str(n),
  description: if calc.rem(n, 13) == 0 {
    "A longer description that wraps naturally across lines while retaining its row, amount and repeated column heading."
  } else { "Supplied record " + str(n) },
  amount: (amount: "1499.00", currency: "USD"),
))
#(kit.data-table)(
  columns: (
    (path: ("reference",), label: "Reference", kind: "text", width: 65pt),
    (path: ("description",), label: "Description", kind: "text", width: 1fr),
    (path: ("amount",), label: "Amount", kind: "money", width: 96pt),
  ),
  rows: rows,
)
