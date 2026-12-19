# Brandloom 0.0.1 package manifest

**Public entry:** `src/lib.typ`. **Compiler:** Typst 0.15.0. **Render envelope:** `brand.render/1`. **Dependency direction:** consumer → Brandloom; Brandloom has no external Typst package dependencies.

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
| `examples/native/`, `examples/components/` | Papers, media, long tables, presets, and component catalog |
| `fonts/` | DejaVu fonts for reproducible local examples and the manual |
| `docs/` | Manual, public API, schema, and historical recipe measurements |
| `scripts/`, `justfile`, `flake.nix` | Compile, check, stage, and install workflows |

Preview staging includes `src/`, `typst.toml`, `README.md`, `LICENSE`, and the linked API, schema, and PDF manual. The manifest excludes documentation from the downloaded package bundle. Media examples require local fixture files under `assets/`. Generated example PDFs stay out of Git.

Folio supplied architectural inspiration. The Chimera examples keep their project-specific schemas and recipes under `examples/`.
