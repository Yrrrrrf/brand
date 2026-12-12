#import "../../../../src/lib.typ": define-template
#import "../../schemas.typ" as s
#import "../../labels.typ": labels

#let cma = define-template(
  id: "listing/cma",
  version: "0.0.1",
  schema: s.object((
    subject: s.req("object", fields: (
      address: s.string,
      owner_name: s.string,
      description: s.string,
      facts: s.facts,
      hero_asset: s.asset,
    )),
    prepared_by: s.person,
    prepared_date: s.date,
    disclaimer: s.string,
    chart_asset: s.asset,
    comparables: s.req("array", items: s.object((
      address: s.string,
      sold_date: s.date,
      sold_price: s.money,
      facts: s.facts,
      distance_display: s.req("string"),
      image_asset: s.asset,
      price_per_area: (kind: "money"),
      price_per_area_label: s.optional-string,
    ))),
    market_stats: s.req("object", fields: (
      median_price: s.money,
      avg_days_on_market: s.req("number"),
      price_trend_percent: s.req("percent"),
    )),
    valuation: s.req("object", fields: (
      estimated_value: s.money,
      confidence_range: s.req("object", fields: (low: s.money, high: s.money)),
      methodology: s.string,
    )),
  )),
  validate: (data, ctx) => {
    for (i, comp) in data.comparables.enumerate() {
      assert(
        "price_per_area" not in comp
          or comp.at("price_per_area_label", default: "").trim() != "",
        message: "BRAND_REQUIRED_FIELD at data.comparables["
          + str(i)
          + "].price_per_area_label",
      )
    }
    none
  },
  render: (kit, data, ctx) => {
    let l = labels(kit)
    let pct = data.market_stats.price_trend_percent
    let negative = (
      pct.starts-with("-")
        and pct.replace("-", "").replace(".", "").replace("0", "") != ""
    )
    let zero = pct.replace("-", "").replace(".", "").replace("0", "") == ""
    [
      #(kit.page)(footer: none)[
        #(kit.cover)(
          title: l.cma,
          subtitle: data.subject.address + "\n" + data.subject.owner_name,
          date: (kit.date)(data.prepared_date),
          contact: data.prepared_by,
        )
      ]
      #pagebreak()
      #(kit.section)(id: "subject", title: l.subject)[
        #(kit.hero)(
          data.subject.at("hero_asset", default: none),
          title: data.subject.address,
          height: 200pt,
          required: false,
        )
        #v((kit.space)())
        #(kit.facts)(data.subject.facts)
        #v((kit.space)())
        #data.subject.description
      ]
      #pagebreak()
      #(kit.section)(id: "comparables", title: l.comparables)[
        #if data.comparables.len() == 0 { l.no_comparables }
        #for comp in data.comparables {
          (kit.card)(title: comp.address)[
            #if "image_asset" in comp {
              (kit.media)(comp.image_asset, height: 120pt, fit: "cover")
              v(8pt)
            }
            #(kit.metric)(l.price, (kit.money)(comp.sold_price))
            #v(8pt)
            #(kit.facts)(comp.facts)
            #v(8pt)
            #(kit.fine-print)(
              l.sold
                + ": "
                + (kit.date)(comp.sold_date)
                + " · "
                + l.distance
                + ": "
                + comp.distance_display,
            )
            #if "price_per_area" in comp {
              parbreak()
              (kit.fine-print)(
                comp.price_per_area_label
                  + ": "
                  + (kit.money)(comp.price_per_area),
              )
            }
          ]
          v((kit.space)())
        }
      ]
      #pagebreak()
      #(kit.section)(id: "market", title: l.market)[
        #(kit.metric)(l.median_price, (kit.money)(
          data.market_stats.median_price,
        ))
        #v((kit.space)())
        #(kit.metric)(l.days, str(data.market_stats.avg_days_on_market))
        #v((kit.space)())
        #(kit.metric)(
          l.trend,
          (if negative { "↓ " } else if zero { "→ " } else { "↑ " })
            + (kit.percent)(pct),
          intent: if negative { "danger" } else if zero { "neutral" } else {
            "success"
          },
        )
        #if "chart_asset" in data {
          v((kit.space)())
          (kit.media)(data.chart_asset, height: 200pt)
        }
      ]
      #pagebreak()
      #(kit.section)(id: "valuation", title: l.valuation)[
        #(kit.metric)(l.valuation, (kit.money)(data.valuation.estimated_value))
        #v((kit.space)())
        #(kit.facts)(
          (
            (
              label: l.range,
              value: (kit.money)(data.valuation.confidence_range.low)
                + " – "
                + (kit.money)(data.valuation.confidence_range.high),
            ),
          ),
          columns: 1,
        )
        #(kit.section)(
          id: "methodology",
          title: l.methodology,
          level: 2,
        )[#data.valuation.methodology]
        #v((kit.space)())
        #(kit.note)(title: l.disclaimer, data.disclaimer)
      ]
    ]
  },
)

