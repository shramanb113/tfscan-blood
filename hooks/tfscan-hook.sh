#!/usr/bin/env bash
# pre-commit hook: scan the whole repository (modules need it), then fail only on
# findings in the files being committed.
# Arguments: optional "--check ID,ID" first, then the file names pre-commit passes.
# Set TFSCAN_BIN to use your own build instead of the released Linux binary.
set -euo pipefail

version=v0.1.0
sha256=48cb2ff5de1a64009adba400cffa945674bdcd3c6a2e725503d300b6e316bde7
url=https://github.com/shramanb113/tfscan-blood/releases/download/$version/tfscan-linux-x86_64.tar.gz

checks=()
while [ "${1:-}" = "--check" ]; do
    checks+=(--check "$2")
    shift 2
done

bin=${TFSCAN_BIN:-}
if [ -z "$bin" ]; then
    if [ "$(uname -s)-$(uname -m)" != "Linux-x86_64" ]; then
        echo "tfscan: no released binary for $(uname -s) $(uname -m); set TFSCAN_BIN to your own build" >&2
        exit 2
    fi
    cache=${XDG_CACHE_HOME:-$HOME/.cache}/tfscan/$version
    bin=$cache/tfscan-linux-x86_64/tfscan
    if [ ! -x "$bin" ]; then
        mkdir -p "$cache"
        tmp=$(mktemp -d "$cache/download.XXXXXX")
        trap 'rm -rf "$tmp"' EXIT
        curl -fsSL "$url" -o "$tmp/tfscan.tar.gz"
        echo "$sha256  $tmp/tfscan.tar.gz" | sha256sum -c --quiet -
        tar -xzf "$tmp/tfscan.tar.gz" -C "$cache"
    fi
fi

out=$(mktemp)
err=$(mktemp)
trap 'rm -rf "$out" "$err" ${tmp:+"$tmp"}' EXIT

status=0
"$bin" -d . ${checks[@]+"${checks[@]}"} >"$out" 2>"$err" || status=$?
# 0: clean, 1: findings, anything else: the scan itself failed.
if [ "$status" -gt 1 ]; then
    cat "$err" >&2
    exit "$status"
fi

found=0
while IFS= read -r line; do
    case $line in *" FAILED "*) ;; *) continue ;; esac
    where=${line#* FAILED }
    for file in "$@"; do
        if [[ $where == "$file "* ]]; then
            echo "$line"
            found=1
            break
        fi
    done
done <"$out"

# A committed file that did not parse was not checked, so do not let it pass quietly.
while IFS= read -r line; do
    for file in "$@"; do
        if [[ $line == *"parse failed: "*"$file"* ]]; then
            echo "$line" >&2
            found=1
            break
        fi
    done
done <"$err"

exit "$found"
