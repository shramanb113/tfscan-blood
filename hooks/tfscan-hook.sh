#!/usr/bin/env bash
# pre-commit hook: scan the whole repository (modules need it), then fail only on
# findings in the files being committed.
# Arguments: optional "--check ID,ID" first, then the file names pre-commit passes.
# Set TFSCAN_BIN to use your own build instead of the released Linux binary.
set -euo pipefail

checks=()
while [ "${1:-}" = "--check" ]; do
    checks+=(--check "$2")
    shift 2
done

. "$(dirname "${BASH_SOURCE[0]}")/fetch.sh"
bin=$(tfscan_binary)
lines_flags "$bin"

out=$(mktemp)
err=$(mktemp)
trap 'rm -f "$out" "$err"' EXIT

status=0
"$bin" -d . ${format[@]+"${format[@]}"} ${checks[@]+"${checks[@]}"} >"$out" 2>"$err" || status=$?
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
