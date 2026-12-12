#import "../../src/lib.typ": make-brand
#import "../data.typ": person
#let kit = make-brand(identity: (
  name: "Northstar Studio",
  tagline: "Clear documents",
  contact: (website: "https://example.test"),
))
#show: kit.document.with(meta: (title: "Letterhead", page_numbers: true))
#(kit.letterhead)(
  title: "Project handover",
  reference: "LETTER-001",
  date: (kit.date)("2026-10-10"),
)
#(
  kit.body
)[The attached information is ready for review. This is a synthetic correspondence example.]
#(kit.signature)(person, date: (kit.date)("2026-10-10"))
