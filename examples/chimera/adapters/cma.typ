#import "shared.typ" as s
#let map-input(raw, config) = {
  let keys = (
    ("bedrooms", "Bedrooms", ""),
    ("bathrooms", "Bathrooms", ""),
    ("sqft", "Interior", " sq ft"),
    ("year_built", "Built", ""),
  )
  let p = raw.subject_property
  let subject = s.with-asset(
    (
      address: p.address,
      owner_name: p.owner_name,
      description: p.description,
      facts: s.facts(p, keys),
    ),
    "hero_asset",
    p.image,
    "hero",
    config,
  )
  let comps = raw.comparables.map(comp => {
    let data = (
      address: comp.address,
      sold_date: comp.sold_date,
      sold_price: s.exact-money(
        comp.sold_price,
        config.currency,
        "comparables.sold_price",
      ),
      facts: s.facts(comp, keys.slice(0, 3)),
      distance_display: str(comp.distance_miles) + " miles",
    )
    s.with-asset(data, "image_asset", comp.image, "hero", config)
  })
  let stats = raw.market_stats
  s.require(
    type(stats.price_trend_percent) == str,
    "market_stats.price_trend_percent",
    "producer must supply exact expressed percentage text",
  )
  let valuation = raw.valuation
  s.require(
    type(valuation.confidence_range) == array
      and valuation.confidence_range.len() == 2,
    "valuation.confidence_range",
    "expected supplied low/high pair",
  )
  s.mapped(
    (
      subject: subject,
      prepared_by: s.person(raw.generated_by),
      prepared_date: raw.generated_at,
      comparables: comps,
      market_stats: (
        median_price: s.exact-money(
          stats.median_price,
          config.currency,
          "market_stats.median_price",
        ),
        avg_days_on_market: stats.avg_days_on_market,
        price_trend_percent: stats.price_trend_percent,
      ),
      valuation: (
        estimated_value: s.exact-money(
          valuation.estimated_value,
          config.currency,
          "valuation.estimated_value",
        ),
        confidence_range: (
          low: s.exact-money(
            valuation.confidence_range.first(),
            config.currency,
            "valuation.low",
          ),
          high: s.exact-money(
            valuation.confidence_range.last(),
            config.currency,
            "valuation.high",
          ),
        ),
        methodology: valuation.methodology,
      ),
      disclaimer: config.disclaimer,
    ),
    config,
  )
}
