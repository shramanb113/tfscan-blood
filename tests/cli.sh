#!/bin/sh
# Options and the readable report. Each tests/cli/expected file holds the report checkov 3.4.20
# gives for the same arguments (banner and colour aside); `exit N` is the exit code.
# usage: tests/cli.sh [TFSCAN_BINARY] [--record]
cd "$(dirname "$0")/cli/project" || exit 2
bin=${1:-../../../tfscan}
case $bin in /*) ;; *) bin=$OLDPWD/$bin ;; esac
PWD=$(pwd)
export PWD
status=0

run() {
  name=$1
  shift
  got=$("$bin" --check CKV_AWS_27,CKV_AWS_338 "$@" 2>/dev/null; echo "exit $?")
  if [ "$record" = --record ]; then
    printf '%s\n' "$got" > "../expected/$name"
  elif printf '%s\n' "$got" | diff "../expected/$name" -; then
    echo "ok   cli/$name"
  else
    echo "FAIL cli/$name"
    status=1
  fi
}

record=${2:-}
run report -d .
run skip-check-none -d . --skip-check 'CKV_AWS_9*'
run skip-check-both -d . --skip-check CKV_AWS_27
run soft-fail -d . --soft-fail
run file -f main.tf
run files -f main.tf -f variables.tf
run skip-path -d . --skip-path legacy
run skip-path-regex -d . --skip-path 'leg.cy/.*\.tf$'
run lines -d . -o lines
exit $status
