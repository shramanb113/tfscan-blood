#!/usr/bin/env bash
# GitHub Action entry point. Inputs arrive as environment variables, never as shell text.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/fetch.sh"

dir=${INPUT_DIRECTORY:-.}
checks=()
if [ -n "${INPUT_CHECKS:-}" ]; then
    checks=(--check "$INPUT_CHECKS")
fi

bin=$(tfscan_binary)
lines_flags "$bin"
out=$(mktemp)
err=$(mktemp)
trap 'rm -f "$out" "$err"' EXIT

status=0
"$bin" -d "$dir" ${format[@]+"${format[@]}"} ${checks[@]+"${checks[@]}"} >"$out" 2>"$err" || status=$?

# File names come from the repository being scanned, so escape them for workflow commands.
escape() {
    local s=$1
    s=${s//'%'/'%25'}
    s=${s//$'\r'/'%0D'}
    s=${s//$'\n'/'%0A'}
    printf '%s' "$s"
}
property() {
    local s
    s=$(escape "$1")
    s=${s//':'/'%3A'}
    s=${s//','/'%2C'}
    printf '%s' "$s"
}

prefix=${dir#./}
prefix=${prefix%/}
if [ -z "$prefix" ] || [ "$prefix" = "." ]; then prefix=; else prefix=$prefix/; fi

# 0: clean, 1: findings, anything else: the scan itself failed.
if [ "$status" -gt 1 ]; then
    echo "::error title=tfscan::$(escape "$(cat "$err")")"
    exit "$status"
fi

while IFS= read -r line; do
    [ -n "$line" ] && echo "::warning title=tfscan::$(escape "$line")"
done <"$err"

found=0
while IFS= read -r line; do
    case $line in *" FAILED "*) ;; *) continue ;; esac
    id=${line%% *}
    where=${line#* FAILED }
    file=${where% *}
    echo "::error file=$(property "$prefix$file"),title=$(property "$id")::$(escape "$id failed for ${where##* } in $prefix$file")"
    found=$((found + 1))
done <"$out"

echo "tfscan: $found finding(s)"
[ -n "${GITHUB_OUTPUT:-}" ] && echo "findings=$found" >>"$GITHUB_OUTPUT"

if [ "$found" -gt 0 ] && [ "${INPUT_SOFT_FAIL:-false}" != "true" ]; then
    exit 1
fi
