[group('ci')]
[doc('Run Brandloom tests, then check the package entry point')]
ci: test check

[group('deploy')]
[doc('Stage the checked Brandloom package in build/package/<profile>')]
build profile='local': (_profile profile) ci manual (_stage-package profile)

[group('deploy')]
[doc('Build from clean generated output')]
cycle: prepare build

[group('deploy')]
[doc('Install Brandloom in the local Typst package store')]
[script('nu')]
deploy-local:
    if ("../scripts/_workspace.just" | path exists) {
        ^$env.TYPST_JUST _workspace-deploy local
        return
    }
    let source = "build/package/local"
    ^$env.TYPST_JUST build local
    let pkg = (open ($source | path join "typst.toml") | get package)
    if $pkg.name !~ '^[a-z][a-z0-9-]*$' or $pkg.version !~ '^\d+\.\d+\.\d+$' {
        error make {msg: "Invalid name or version in the staged typst.toml"}
    }
    let data = ($env.XDG_DATA_HOME? | default ($nu.home-dir | path join ".local" "share"))
    let packages = ($env.TYPST_PACKAGE_PATH? | default ($data | path join "typst" "packages"))
    let destination = ($packages | path join "local" $pkg.name $pkg.version | path expand --no-symlink)
    if ($destination | path type) == "symlink" {
        error make {msg: $"Expected a directory at ($destination), found a symlink"}
    }
    ^$env.TYPST_JUST _copy-package $source $destination
    ^$env.TYPST_JUST _status $pkg.name installed $destination

[group('deploy')]
[doc('Stage Brandloom and open a Typst Universe preview PR')]
deploy-preview: (_workspace-deploy 'preview')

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
