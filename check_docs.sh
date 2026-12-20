#!/usr/bin/env bash
# check_docs.sh: compile and run every program in docs/wiki/snippets/ and compare
# its output with docs/wiki/snippets/expected/<name>.out.
#
# Usage:   ./check_docs.sh [path-to-mylangc]      (default: ./bin/mylangc)
# Exit 0 when every snippet compiles, runs and prints the expected output.
# The files in docs/wiki/snippets/broken/ show code that does not work; they are
# not run.
#
# Each compile and each run has a time limit. Set CAP to a command prefix to
# add a memory limit as well, for example on a systemd machine:
#   CAP="systemd-run --user --scope -p MemoryMax=4G -p MemorySwapMax=0 --quiet" ./check_docs.sh
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
CC=${1:-$HERE/bin/mylangc}
CAP=${CAP:-}
[ -x "$CC" ] || { echo "no compiler at $CC"; exit 2; }
WORK=$(mktemp -d "${TMPDIR:-/tmp}/mylang-docs.XXXXXX")
pass=0; fail=0
for src in "$HERE"/docs/wiki/snippets/*.rl; do
  name=$(basename "$src" .rl)
  exp="$HERE/docs/wiki/snippets/expected/$name.out"
  if [ ! -f "$exp" ]; then
    echo "FAIL $name (no expected output file)"; fail=$((fail+1)); continue
  fi
  if ! $CAP timeout 60 "$CC" --native "$src" -o "$WORK/$name" > "$WORK/$name.compile.log" 2>&1; then
    echo "FAIL $name (compile; see $WORK/$name.compile.log)"; fail=$((fail+1)); continue
  fi
  (cd "$WORK" && $CAP timeout 20 "./$name" < /dev/null > "$name.out" 2> "$name.err")
  rc=$?
  if [ $rc -eq 0 ] && cmp -s "$WORK/$name.out" "$exp"; then
    echo "ok   $name"; pass=$((pass+1))
  else
    echo "FAIL $name (exit $rc; output in $WORK/$name.out, expected $exp)"; fail=$((fail+1))
  fi
done
echo "passed $pass, failed $fail (work directory: $WORK)"
[ $fail -eq 0 ]
