[group('dev')]
[doc('Render a Brandloom document')]
run source='examples/minimal.typ' output='build/minimal.pdf': (_compile source output 'fonts') (_status 'brand' 'rendered' output)

[group('dev')]
[doc('Render the Brandloom manual')]
manual: (run 'docs/manual.typ' 'docs/manual.pdf')

[group('dev')]
[doc('Remove generated build output')]
prune: _prune-build

[group('dev')]
[doc('Clear generated build output before a clean build')]
prepare: prune
