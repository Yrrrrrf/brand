[group('test')]
[doc('Compile the native Brandloom examples and smoke tests, or one selected document')]
[script('bash')]
test $fixture='':
    set -euo pipefail
    if [[ -n "$fixture" ]]; then
        "$TYPST_JUST" _compile "$fixture" - fonts >/dev/null
        "$TYPST_JUST" _status brand passed "$fixture"
        exit
    fi
    "$TYPST_JUST" _status brand testing "native examples"
    for document in examples/minimal.typ examples/branding-demo.typ \
        examples/i18n-demo-en.typ examples/i18n-demo-es.typ \
        examples/native/letterhead.typ examples/native/long-table.typ \
        examples/native/preset-*.typ examples/native/receipt.typ examples/native/zones.typ; do
        "$TYPST_JUST" _compile "$document" - fonts >/dev/null
    done
    if [[ -f assets/manifest.json ]]; then
        for document in examples/native/media.typ examples/components/catalog.typ; do
            "$TYPST_JUST" _compile "$document" - fonts >/dev/null
        done
    fi
    "$TYPST_JUST" _status brand passed "native examples"

[group('test')]
[doc('Compile the native long-table example')]
@tables:
    "$TYPST_JUST" _compile examples/native/long-table.typ - fonts >/dev/null
