#import "../../src/lib.typ": make-brand
#let kit = make-brand(identity: (name: "Northstar Studio"))
#show: kit.document.with(meta: (
  title: "One document, three papers",
  page_numbers: true,
  watermark: "DRAFT",
))
#(kit.page)(footer: none)[
  #(kit.cover)(
    title: "One document",
    subtitle: "The cover intentionally has no visible page count.",
  )
]
#pagebreak()
#(kit.page)(paper: "a4")[
  #(kit.heading)[A4 zone]
  #(kit.body)[Metadata and counters are not reset.]
]
#pagebreak()
#(kit.page)(paper: "a5")[
  #(kit.heading)[A5 zone]
  #(kit.body)[The last zone retains page 3 of 3.]
]
