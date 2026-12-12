#import "../src/lib.typ": make-brand
#import "i18n-demo-data.typ": catalog
#let kit = make-brand(
  identity: (name: "Taller Álamo"),
  locale: "es",
  catalog: catalog,
)
#show: kit.document.with(meta: (title: "Locale demo", page_numbers: true))
#(kit.heading)[#(kit.t)("review")]
#(kit.body)[#(kit.t)("detail")]
#(kit.body)[#(kit.date)("2024-02-29")]
#(kit.data-table)(
  columns: ((path: ("value",), label: "Boolean", kind: "boolean"),),
  rows: ((value: false), (value: true)),
)
