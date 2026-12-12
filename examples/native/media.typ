#import "../../src/lib.typ": make-brand
#let kit = make-brand(
  identity: (name: "Northstar Studio", logo_asset: "company-logo"),
  assets: json("/assets/manifest.json"),
)
#show: kit.document.with(meta: (
  title: "Media and wrapping",
  page_numbers: true,
  watermark: "DRAFT",
))
#(kit.letterhead)(title: "Media and long text")
#(kit.hero)(
  "property-hero",
  title: "A long property title with enough words to wrap safely without hiding the illustration or colliding with the description",
  subtitle: "123 Extended Example Lane, Demonstration District, Somewhere, TX 00000",
  height: 160pt,
)
#v((kit.space)())
#(
  kit.body
)[The title stays in normal document flow below the supplied asset. The image is a synthetic local illustration.]
#(kit.media)(
  "company-logo",
  width: 120pt,
  height: 40pt,
  fit: "contain",
  caption: "Contained logo",
)
#(kit.media)(none, required: false)
