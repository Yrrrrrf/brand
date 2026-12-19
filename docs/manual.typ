#import "../src/lib.typ": make-brand
#let kit = make-brand(
  identity: (name: "Brandloom", tagline: "v0.0.1"),
  tokens: (
    colors: (primary: rgb("#145e70")),
    page: (paper: "a4", margin: 20mm),
  ),
)
#show: kit.document.with(meta: (
  title: "Brandloom v0.0.1 — Manual",
  author: "Brandloom",
  subject: "A native document engine",
  page_numbers: true,
  created_at: "2026-10-10T22:00:00Z",
))
#set text(font: "DejaVu Sans")
#show raw: set text(font: "DejaVu Sans Mono", size: 8pt)
#(kit.letterhead)(
  title: "Brandloom v0.0.1",
  subtitle: "A reusable engine for branded business documents",
)
#(kit.section)(id: "purpose", title: "What the core owns", level: 2)[
  Brandloom resolves identity, tokens, locale and assets once. A bound kit renders recurring document components; a trusted descriptor declares a schema and selects content. The runner validates the data and wraps it in one native document.
]
#v((kit.space)())
#(kit.data-table)(
  columns: (
    (path: ("owner",), label: "Owner", kind: "text"),
    (path: ("work",), label: "Responsibility", kind: "text", width: 3fr),
  ),
  rows: (
    (
      owner: "Brandloom",
      work: "Theme, chrome, typed components, exact display, schema validation",
    ),
    (
      owner: "Consumer",
      work: "Domain fields, labels, section order, supplied totals and legal text",
    ),
    (
      owner: "Host",
      work: "Trusted template choice, data production, authorized bytes/fonts, compiler root",
    ),
  ),
)
#v((kit.space)())
#(kit.note)(
  title: "One-way dependency",
  intent: "info",
)[Folio inspired the module structure. Brandloom is independent; future Folio → Brandloom adoption can use the public facade.]
#(kit.section)(id: "native", title: "Start with a kit", level: 2)[
  ```typst
  #import "@preview/brandloom:0.0.1": make-brand
  #let kit = make-brand(identity: (name: "Northstar Studio"))
  #show: kit.document.with(meta: (title: "Hello", page_numbers: true))
  #(kit.card)(title: "Ready")[Your content.]
  ```
  Parentheses are required for dictionary-held functions. The show-rule form binds the document function with native .with.
]
#pagebreak()
#(kit.section)(id: "templates", title: "Typed templates", level: 1)[
  ```typst
  #let receipt = define-template(
    id: "demo/receipt", version: "0.0.1",
    schema: (kind: "object", fields: (
      total: (kind: "money", required: true),
    )),
    render: (kit, data, ctx) => [
      #(kit.metric)("Total", (kit.money)(data.total))
    ],
  )
  #show: render-document.with(
    template: receipt, brand: kit,
    data: (total: (amount: "1499.00", currency: "USD")),
  )
  ```
  Objects are closed. Missing required fields fail. Optional absent fields stay absent, defaults apply only when declared, and null requires nullable: true. Zero and false remain values. Validation hooks return none and never recalculate domain figures.
]
#v((kit.space)())
#(kit.section)(id: "display", title: "Exact display", level: 2)[
  Money uses exact two-decimal strings and an explicit ISO currency. Dates must exist on the Gregorian calendar. Percent strings are expressed percentages, so “0.16” prints 0.16%. Untrusted-looking strings remain literal text.
]
#v((kit.space)())
#(kit.facts)(
  (
    (label: "Zero", value: (kit.money)((amount: "0.00", currency: "USD"))),
    (
      label: "Negative",
      value: (kit.money)((amount: "-1499.00", currency: "EUR")),
    ),
  ),
  columns: 2,
)
#v((kit.space)())
#(kit.note)(
  title: "Accounting remains upstream",
  intent: "warning",
)[Brandloom does not compute taxes, seller proceeds, price per area or valuations. It displays supplied values.]
#pagebreak()
#(kit.section)(id: "components", title: "Recurring composition", level: 1)[
  Content: heading, section, body, fine-print, card, badge, metric, facts and note.

  Data: typed data-table and supplied-value summary.

  Identity: party, party-grid, contact, signature, letterhead and cover.

  Media: approved local image, hero and masthead.

  Advanced callers can use explicit raw card/badge/metric/table/media primitives.
]
#v((kit.space)())
#(kit.section)(id: "layout", title: "Safe native layout", level: 2)[
  Tables use native repeating headers and normal page flow; the fixture retains 220 rows across nine pages. Hero text flows beneath media and wraps. Long notes remain in the body. A declared missing asset fails; optional media can be omitted.

  One document wrapper owns metadata, typography, header/footer, watermark and page counts. Explicit page zones can change paper or suppress chrome without resetting counters. The native zone example moves through US Letter, A4 and A5.
]
#v((kit.space)())
#(kit.section)(id: "brands", title: "Brands and language", level: 2)[
  Corporate, minimal and editorial presets share one complete token contract. User leaves override preset/default leaves. A primary override derives the table header color unless explicitly set. Null is not a fallback. en/es catalogs have matching keys; custom native catalogs require parity.

  Independent kits retain their captured fonts, colors, spacing and locale, even when composed in another kit's document. Bundled DejaVu fonts make the checked build explicit.
]
#pagebreak()
#(kit.section)(id: "bridge", title: "The server boundary", level: 1)[
  A complete brand.render/1 envelope contains schema, brand, document, data and assets. The host chooses a trusted fixed template; the bridge checks ID/revision, converts typed JSON tokens and calls the normal runner. No payload can choose an import or evaluate source.

  Legacy data_file entries use one shared loader plus consumer adapters. Exact decimal text and configured currency are mandatory. Old URLs/paths are mapped to host-staged logical assets. The six modern and legacy recipes converge on one engine.
]
#v((kit.space)())
#(kit.data-table)(
  columns: (
    (path: ("id",), label: "Chimera recipe", kind: "text"),
    (path: ("purpose",), label: "Display proof", kind: "text"),
  ),
  rows: (
    (id: "commerce/invoice", purpose: "Customer, items, supplied total"),
    (
      id: "commerce/corporate_blue",
      purpose: "Parties, dates, supplied totals, terms",
    ),
    (
      id: "listing/listing-sheet",
      purpose: "Property, features, contact, disclaimers",
    ),
    (
      id: "listing/cma",
      purpose: "Cover, subject, comparables, market, valuation",
    ),
    (id: "listing/sellers-net", purpose: "Supplied sale/expenses/net"),
    (
      id: "marketing/brochure",
      purpose: "Product, ordered specifications, price",
    ),
  ),
)
#v((kit.space)())
#(kit.section)(id: "verify", title: "Build and inspect", level: 2)[
  From the Brandloom source checkout, run #raw("just ci") to compile the native examples and check the package. Run #raw("just build preview") to stage a release, or #raw("just deploy-local") to try an installed import.

  Use Typst 0.15.0 or later. When using Brandloom as an imported package, construct a Typst path in your project before passing a local JSON file or image to Brandloom.
]
