export TYPST_JUST := just_executable()

[private]
[script('bash')]
_status $package $action $detail='':
    printf '  %-7s %-9s %s\n' "$package" "$action" "$detail" >&2

[private]
[script('bash')]
_compile $source $output='' $font_directory='':
    set -euo pipefail
    fonts=()
    if [[ -n "$font_directory" && -d "$font_directory" ]]; then
        fonts=(--font-path "$font_directory")
    fi
    args=("$source")
    if [[ -n "$output" ]]; then
        if [[ "$output" != - ]]; then mkdir -p -- "$(dirname -- "$output")"; fi
        args+=("$output")
    fi
    typst compile --root . "${fonts[@]}" -- "${args[@]}"

[private]
[script('bash')]
[positional-arguments]
_copy-package $source $destination *rules:
    set -euo pipefail
    shift 2
    filters=()
    for rule in "$@"; do filters+=("--filter=$rule"); done
    mkdir -p -- "$destination"
    rsync -r --delete-delay --delete-excluded --delay-updates "${filters[@]}" -- "$source/" "$destination/"

[private]
@_prune-build:
    rm -rf -- build

[private]
[script('bash')]
_workspace-deploy $profile:
    set -euo pipefail
    if [[ ! -f ../scripts/_workspace.just ]]; then
        printf 'Run preview submission from the Typst workspace. To stage it here, use just build preview.\n' >&2
        exit 1
    fi
    "$TYPST_JUST" --justfile ../justfile --working-directory .. deploy brand --to "$profile"

[default]
[group('meta')]
[doc('List Brandloom recipes')]
@list:
    "$TYPST_JUST" --list --unsorted
