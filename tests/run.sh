#!/bin/sh
# Run every fixture with an expected.txt and compare the result lines. The expected lines are
# what checkov 3.4.20 reports for the same directory (check with compare.py).
# usage: tests/run.sh [TFSCAN_BINARY]
cd "$(dirname "$0")" || exit 2
bin=${1:-../tfscan}
case $bin in /*) ;; *) bin=$PWD/$bin ;; esac
status=0
for want in */expected.txt; do
  dir=${want%/expected.txt}
  checks=$(cut -d' ' -f1 "$want" | sort -u | paste -sd, -)
  if "$bin" -d "$dir" -o lines --check "$checks" | diff "$want" - ; then
    echo "ok   $dir"
  else
    echo "FAIL $dir"
    status=1
  fi
done
sh cli.sh "$bin" || status=1
exit $status
