#import "../../../../src/lib.typ": define-template
#import "../../schemas.typ" as s
#import "../../labels.typ": labels

#let listing-sheet = define-template(
  id: "listing/listing-sheet",
  version: "0.0.1",
  schema: s.object((
    property: s.req("object", fields: (
      title: s.string,
      address: s.string,
      description: s.string,
      price: s.money,
      facts: s.facts,
      features: s.strings,
      hero_asset: s.asset,
    )),
    agent: s.person,
    compliance: s.req("object", fields: (
      legal_disclaimers: s.strings,
      mls_id: s.optional-string,
    )),
  )),
  render: (kit, data, ctx) => {
    let l = labels(kit)
    [
      #(kit.hero)(
        data.property.at("hero_asset", default: none),
        title: data.property.title,
        subtitle: data.property.address,
        height: 155pt,
        required: false,
      )
      #v((kit.space)())
      #(kit.metric)(l.price, (kit.money)(data.property.price))
      #v((kit.space)())
      #(kit.facts)(data.property.facts)
      #(kit.section)(
        id: "about",
        title: l.about,
        level: 2,
      )[#data.property.description]
      #if data.property.features.len() > 0 {
        (kit.section)(id: "features", title: l.features, level: 3)[#list(
          ..data.property.features,
        )]
      }
      #v((kit.space)())
      #(kit.contact)(data.agent)
      #v((kit.space)())
      #if data.compliance.legal_disclaimers.len() > 0 {
        (kit.note)(title: l.compliance, list(
          ..data.compliance.legal_disclaimers,
        ))
      }
      #if "mls_id" in data.compliance {
        (kit.fine-print)("MLS ID: " + data.compliance.mls_id)
      }
    ]
  },
)

