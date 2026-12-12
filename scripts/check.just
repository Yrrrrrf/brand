[group('check')]
[doc('Verify the Brand package entry point compiles')]
@check:
    "$TYPST_JUST" _compile src/lib.typ - fonts >/dev/null
    "$TYPST_JUST" _status brand passed "package entry point"

[group('check')]
[doc('Verify formatting of Brand-owned Typst files')]
@lint:
    typstyle --check src examples docs

[group('check')]
[doc('Format Brand-owned Typst files')]
@fmt:
    typstyle -i src examples docs
