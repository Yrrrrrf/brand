# Measured boilerplate removal

The supplied old six templates contain **657** nonempty/noncomment lines. The new six typed recipes contain **203** under the same rule, a recipe-only difference of **454 lines (69.1%)**.

| Template | Old template | New typed recipe |
| --- | ---: | ---: |
| `commerce/corporate_blue.typ` | 102 | 32 |
| `commerce/invoice.typ` | 22 | 22 |
| `listing/cma.typ` | 247 | 77 |
| `listing/listing-sheet.typ` | 167 | 27 |
| `listing/sellers-net.typ` | 90 | 24 |
| `marketing/brochure.typ` | 29 | 21 |

This percentage compares only those six recipe files. It is **not** a total-repository reduction, coverage rate or acceptance score. Old templates had no equivalent closed schemas/strict bridges/failure suite; new recipes include their schema declarations.

| Separate current cost | Noncomment lines |
| --- | ---: |
| Shared consumer schema/labels | 51 |
| Modern entry glue | 18 |
| Legacy entry glue | 36 |
| Explicit legacy adapters | 133 |
| Reusable Brandloom engine | 905 |

All current consumer recipes/helpers/entries/adapters total 441 lines. Engine lines are a shared reusable cost. Neither the old seven design helpers nor the new docs/tests/assets are included in the recipe comparison.

The direct responsibility proof matters more than line count: recipes have zero JSON/sys.inputs reads, page/font/palette setup, raw table-cell flattening or private Brandloom imports. They declare domain fields/labels/content and compose bound components. The core does not import the consumer.

Reproducing the historical comparison requires the original six templates and measurement script. The count omits blank lines and lines beginning with `//`. It includes inline comments and native schema declarations.
