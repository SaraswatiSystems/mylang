#!/usr/bin/env bash
# check_examples.sh: compile and run every program in examples/, and compare
# its output with examples/expected/<name>.out.
#
# Usage:   ./check_examples.sh [path-to-mylangc]      (default: ./bin/mylangc)
# Exit 0 when every example compiles, runs and prints the expected output.
#
# Each compile and each run has a time limit. Set CAP to a command prefix to
# add a memory limit as well, for example on a systemd machine:
#   CAP="systemd-run --user --scope -p MemoryMax=4G -p MemorySwapMax=0 --quiet" ./check_examples.sh
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
CC=${1:-$HERE/bin/mylangc}
CAP=${CAP:-}
[ -x "$CC" ] || { echo "no compiler at $CC"; exit 2; }
WORK=$(mktemp -d "${TMPDIR:-/tmp}/mylang-examples.XXXXXX")
pass=0; fail=0
for src in "$HERE"/examples/*.rl; do
  name=$(basename "$src" .rl)
  exp="$HERE/examples/expected/$name.out"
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
