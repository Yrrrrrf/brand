#import "../../src/lib.typ": make-brand
#let kit = make-brand(
  preset: "minimal",
  identity: (name: "Taller Álamo"),
  locale: "es",
  tokens: (page: (paper: "a5", margin: 12mm)),
)
#let mxn(value) = (kit.money)((amount: value, currency: "MXN"))
#show: kit.document.with(meta: (title: "Recibo de ejemplo", page_numbers: true))
#(kit.letterhead)(
  title: "Recibo",
  reference: "REC-001",
  date: (kit.date)("2026-10-10"),
)
#(kit.party)(
  (name: "Cliente Ejemplo", lines: ("Ciudad de México",)),
  title: "Recibido de",
)
#v((kit.space)())
#(kit.data-table)(
  columns: (
    (path: ("description",), label: "Descripción", kind: "text"),
    (path: ("amount",), label: "Importe", kind: "money"),
  ),
  rows: (
    (
      description: "Servicio de ejemplo",
      amount: (amount: "1000.00", currency: "MXN"),
    ),
  ),
)
#v((kit.space)())
#(kit.summary)(
  rows: (
    (label: "Subtotal", value: mxn("1000.00")),
    (label: "IVA de ejemplo (16%)", value: mxn("160.00")),
    (label: "Retención de ejemplo", value: mxn("100.00")),
  ),
  total: (label: "Neto suministrado", value: mxn("1060.00")),
)
#v((kit.space)())
#(
  kit.fine-print
)[Importes suministrados para este ejemplo. Brand no calcula impuestos ni retenciones.]
