#import "../../src/lib.typ": (
  make-brand, raw-badge, raw-card, raw-data-table, raw-media, raw-metric,
)
#import "../data.typ": party, person, recipient
#let kit = make-brand(
  identity: (name: "Northstar Studio"),
  assets: json("/assets/manifest.json"),
)
#show: kit.document.with(meta: (title: "Component catalog", page_numbers: true))
#(kit.masthead)(
  title: "Component catalog",
  subtitle: "Native content bound to one brand",
)
#(kit.section)(id: "content", title: "Content", level: 2)[
  #(kit.card)(title: "A card", intent: "success")[A reusable content container.]
  #v((kit.space)())
  #(kit.badge)("Approved", intent: "success") #h(8pt) #(kit.badge)(
    "Review",
    intent: "warning",
  )
  #v((kit.space)())
  #(kit.metric)("Exact supplied amount", (kit.money)((
    amount: "-1499.00",
    currency: "USD",
  )))
  #v((kit.space)())
  #(kit.facts)(
    ((label: "Quantity", value: "0"), (label: "Present", value: "false")),
    columns: 2,
  )
  #v((kit.space)())
  #(kit.note)(
    title: "A readable note",
    intent: "info",
  )[This note belongs in the body flow.]
]
#pagebreak()
#(kit.section)(id: "identity", title: "People and parties", level: 2)[
  #(kit.party-grid)((
    (title: "From", party: party),
    (title: "To", party: recipient),
  ))
  #v((kit.space)())
  #(kit.contact)(person)
  #(kit.signature)(person, date: "10 Oct 2026")
]
#pagebreak()
#(kit.section)(id: "advanced", title: "Explicit primitives", level: 2)[
  #raw-card(
    title: "Unbound card",
    fill: rgb("#f0f9ff"),
    stroke: 0.5pt + gray,
  )[Explicit styling belongs in advanced custom components.]
  #v(12pt)
  #raw-badge(
    "Raw badge",
    foreground: black,
    background: rgb("#f5f5f5"),
    border: gray,
    padding: 4pt,
    radius: 3pt,
    size: 9pt,
  )
  #v(12pt)
  #raw-metric(
    "Raw metric",
    "42",
    foreground: black,
    muted: gray,
    size: 20pt,
    small: 9pt,
    gap: 4pt,
  )
  #v(12pt)
  #raw-data-table(
    columns: (1fr, 1fr),
    headers: ("Key", "Value"),
    rows: (("Literal", "Text"),),
    header-fill: rgb("#0066cc"),
    header-text: white,
  )
  #v(12pt)
  #raw-media(
    "/assets/company-logo.png",
    width: 120pt,
    height: 40pt,
    fit: "contain",
    caption: "Raw media",
    caption-size: 9pt,
    caption-color: gray,
  )
]
