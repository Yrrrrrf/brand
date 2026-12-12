/// Consumer-owned schemas, deliberately outside Brand src/.
#let req(kind, ..extra) = (kind: kind, required: true, ..extra.named())
#let string = req("string", nonempty: true)
#let strings = req("array", items: (kind: "string"))
#let optional-string = (kind: "string")
#let asset = (kind: "asset")
#let money = req("money")
#let date = req("date")
#let object(fields) = (kind: "object", fields: fields)
#let party = req("object", fields: (
  name: string,
  lines: (kind: "array", items: (kind: "string")),
  email: optional-string,
  phone: optional-string,
))
#let person = req("object", fields: (
  name: string,
  role: optional-string,
  lines: (kind: "array", items: (kind: "string")),
  email: optional-string,
  phone: optional-string,
  photo_asset: asset,
))
#let facts = req("array", items: object((label: string, value: req("string"))))
#let items = req("array", nonempty: true, items: object((
  description: string,
  quantity: req("number"),
  unit_price: money,
  amount: money,
)))
#let column(path, label, kind: "text", ..extra) = (
  path: (path,),
  label: label,
  kind: kind,
  ..extra.named(),
)

