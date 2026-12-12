#import "shared.typ" as s
#let map-input(raw, config) = {
  let property = raw.property
  let features = if type(property.features) == array {
    property.features
  } else {
    s.closed(
      property.features,
      config.feature_vocabulary.map(v => v.key),
      "property.features",
    )
    for value in property.features.values() {
      s.require(
        type(value) == bool,
        "property.features",
        "expected boolean flags",
      )
    }
    config
      .feature_vocabulary
      .filter(v => property.features.at(v.key, default: false))
      .map(v => v.label)
  }
  let p = (
    title: property.title,
    address: property.address.formatted,
    description: property.description,
    price: s.exact-money(property.price, config.currency, "property.price"),
    facts: s.facts(property.specifications, (
      ("bedrooms", "Bedrooms", ""),
      ("bathrooms", "Bathrooms", ""),
      ("sqft", "Interior", " sq ft"),
      ("lot_size", "Lot", " sq ft"),
    )),
    features: features,
  )
  p = s.with-asset(p, "hero_asset", property.media.hero.url, "hero", config)
  let agent = s.with-asset(
    s.person(raw.agent),
    "photo_asset",
    raw.agent.at("photo", default: ""),
    "agent_photo",
    config,
  )
  let identity = s.with-asset(
    (name: raw.branding.company_name, tagline: raw.branding.tagline),
    "logo_asset",
    raw.branding.logo,
    "logo",
    config,
  )
  let compliance = (
    legal_disclaimers: raw.compliance.legal_disclaimers,
    mls_id: raw.compliance.mls_id,
  )
  let watermark = if raw.compliance.watermark_required {
    s.require(
      "watermark_text" in config,
      "config.watermark_text",
      "host must approve literal watermark text",
    )
    config.watermark_text
  } else { none }
  s.mapped(
    (property: p, agent: agent, compliance: compliance),
    config,
    identity: identity,
    watermark: watermark,
  )
}
