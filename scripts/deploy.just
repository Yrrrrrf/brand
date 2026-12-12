[group('ci')]
[doc('Run Brand tests, then check the package entry point')]
ci: test check

[group('deploy')]
[doc('Stage the checked Brand package in build/package/<profile>')]
build profile='local': (_profile profile) ci manual (_stage-package profile)

[group('deploy')]
[doc('Build from clean generated output')]
cycle: prepare build

[group('deploy')]
[doc('Install Brand in the local Typst package store')]
deploy-local: (_workspace-deploy 'brand' 'local')

[group('deploy')]
[doc('Stage Brand and open a Typst Universe preview PR')]
deploy-preview: (_workspace-deploy 'brand' 'preview')

[group('deploy')]
[doc('Install locally and stage preview')]
deploy: deploy-local deploy-preview

[private]
@_profile $profile:
    case "$profile" in local|preview) ;; *) printf 'Choose local or preview.\n' >&2; exit 2 ;; esac

[private]
[script('bash')]
_stage-package $profile:
    set -euo pipefail
    destination="build/package/$profile"
    if [[ "$profile" == preview ]]; then
        "$TYPST_JUST" _copy-package . "$destination" \
            '+ /typst.toml' '+ /LICENSE' '+ /README.md' '+ /src/***' \
            '+ /docs/' '+ /docs/api.md' '+ /docs/schema.md' '+ /docs/manual.pdf' '- *'
    else
        "$TYPST_JUST" _copy-package . "$destination" \
            '+ /typst.toml' '+ /LICENSE' '+ /README.md' \
            '+ /docs/' '+ /docs/manual.pdf' '- *.pdf' '+ /docs/*' \
            '+ /src/***' '+ /examples/***' '- *'
    fi
    "$TYPST_JUST" _status brand staged "$destination"
