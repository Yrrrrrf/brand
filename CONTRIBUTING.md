# Contributing to Brandloom

Use Typst 0.15.0 or later, Bash, Just, and rsync. Nushell is used for local installation. The Nix development shell provides these tools and Typstyle.

```sh
just ci
just run examples/minimal.typ build/minimal.pdf
just manual
just build preview
```

Run `just test examples/path.typ` to check an individual document. The default suite checks the native examples. Media and Chimera examples need image fixtures under `assets/`, which you supply locally. The native media and catalog examples also expect `assets/manifest.json`. For the fixture format, see the [schema documentation](docs/schema.md).

When changing an exported function or a schema, update the corresponding documentation and compile a representative example. Run `just lint` to check formatting with Typstyle. Use `just deploy-local` to test the package from a separate project with an `@local/brandloom:0.0.1` import.

Keep generated example PDFs in `build/`. Refresh `docs/manual.pdf` with `just manual` when you change its source.
