# Brand 0.0.1 package manifest

**Public entry:** `src/lib.typ`. **Compiler:** Typst 0.15.0. **Render envelope:** `brand.render/1`. **Dependency direction:** consumer → Brand; Brand has no external Typst package dependencies.

| Path | Responsibility |
| --- | --- |
| `src/core/` | Validation, assets, document composition, kit construction, runner, JSON bridge |
| `src/theme/` | Canonical tokens, corporate/minimal/editorial packs, typed merge, bound UI |
| `src/primitives/` | Explicit native card/badge/metric/table/media rendering |
| `src/components/` | Recurring branded content, identity, table, summary and media components |
| `src/i18n/` | Strict en/es shared catalog and parity checks |
| `src/utils/` | Exact decimal display and calendar/timestamp validation |
| `src/compute.typ` | Pure inspection/path helpers; no business arithmetic |
| `examples/chimera/` | Six domain schemas, thin recipes, fixtures, adapters, trusted entries |
| `examples/native/`, `examples/components/` | Papers, media, long tables, presets, component catalog |
| `examples/rendered/` | Checked release PDFs |
| `tests/` | Pure contracts, intended failures, source baseline and reviewed raster references |
| `fonts/`, `assets/` | Explicit reproducibility inputs and synthetic example media |
| `docs/` | Manual, contracts, migration, measurements, verification and release evidence |
| `scripts/`, `justfile`, `flake.nix` | Compile/check/stage/install/package workflows |

`typst.toml` excludes documentation/examples/tests/scripts/fonts/build from an installed package. The complete repository ZIP keeps these development and review inputs. Fonts are host inputs, not package-distributed font installation logic.

Folio supplied architectural inspiration; its phases, audit dashboards and project schemas are not copied into Brand. The six old Chimera recipes in the test baseline are user-supplied reference material for a reproducible comparison.
