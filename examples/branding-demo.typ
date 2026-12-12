#import "../src/lib.typ": make-brand
#let a = make-brand(
  identity: (name: "Northstar Studio"),
  tokens: (colors: (primary: rgb("#145e70"))),
  locale: "en",
)
#let b = make-brand(
  preset: "editorial",
  identity: (name: "Taller Álamo"),
  tokens: (
    colors: (primary: rgb("#813c35")),
    fonts: (heading: ("DejaVu Serif",)),
    type: (h2: 22pt),
  ),
  locale: "es",
)
#show: a.document.with(meta: (title: "Captured brands", page_numbers: true))
#(a.heading)[Two independent kits]
#(a.card)(title: "Northstar Studio", intent: "info")[
  English: #(a.date)("2024-02-29"). #(a.t)("yes").
]
#v((a.space)())
#(b.card)(title: "Taller Álamo", intent: "warning")[
  Español: #(b.date)("2024-02-29"). #(b.t)("yes").
]
#v((a.space)())
#(a.heading)(level: 2)[Northstar heading]
#(b.heading)(level: 2)[Título de Álamo]
#(a.body)[English retains its captured typography.]

#(b.body)[Español conserva su tipografía, su catálogo y sus acentos.]

#(a.fine-print)[USD amounts do not change when a second kit is created.]
#(a.body)[#(a.money)((amount: "0.00", currency: "USD"))]
#(b.body)[#(b.money)((amount: "-1499.00", currency: "EUR"))]


#(a.page-numbers)() #h(12pt) #(b.page-numbers)()
