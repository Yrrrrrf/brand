[group('check')]
[doc('Verify the Brandloom package entry point compiles')]
@check:
    "$TYPST_JUST" _compile src/lib.typ - fonts >/dev/null
    "$TYPST_JUST" _status brand passed "package entry point"

[group('check')]
[doc('Verify formatting of Brandloom-owned Typst files')]
@lint:
    typstyle --check src examples docs

[group('check')]
[doc('Format Brandloom-owned Typst files')]
@fmt:
    typstyle -i src examples docs
