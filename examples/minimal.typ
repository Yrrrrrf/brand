#import "../src/lib.typ": make-brand
#let kit = make-brand(identity: (name: "Northstar Studio"))
#show: kit.document.with(meta: (
  title: "Brand — minimal example",
  page_numbers: true,
))
#(kit.letterhead)(
  title: "One engine. Your documents.",
  subtitle: "Brand v0.0.1",
)
#(kit.section)(id: "hello", title: "A small beginning")[
  #(kit.card)(
    title: "A bound kit",
  )[Identity, tokens, locale and assets are resolved once.]
  #v((kit.space)())
  #(kit.metric)("Supplied amount", (kit.money)((
    amount: "1499.00",
    currency: "USD",
  )))
]
