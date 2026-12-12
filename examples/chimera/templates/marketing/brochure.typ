#import "../../../../src/lib.typ": define-template
#import "../../schemas.typ" as s
#import "../../labels.typ": labels

#let brochure = define-template(
  id: "marketing/brochure",
  version: "0.0.1",
  schema: s.object((
    title: s.string,
    sku: s.string,
    price: s.money,
    specifications: s.req("array", nonempty: true, items: s.object((
      label: s.string,
      value: s.req("string"),
    ))),
    product_asset: s.asset,
  )),
  render: (kit, data, ctx) => {
    let l = labels(kit)
    [
      #(kit.letterhead)(title: data.title, subtitle: "SKU: " + data.sku)
      #if "product_asset" in data {
        (kit.media)(data.product_asset, height: 160pt)
        v((kit.space)())
      }
      #(kit.section)(id: "specifications", title: l.specifications, level: 2)[
        #(kit.data-table)(
          columns: (
            s.column("label", l.specification),
            s.column("value", l.value, width: 2fr),
          ),
          rows: data.specifications,
          empty: "error",
        )
      ]
      #v((kit.space)())
      #(kit.metric)(l.price, (kit.money)(data.price))
    ]
  },
)

