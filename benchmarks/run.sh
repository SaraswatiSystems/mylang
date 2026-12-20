#!/usr/bin/env bash
# run.sh: build the benchmark programs with every toolchain found, check that
# every program prints the expected output, then measure compile time, run
# time, peak memory and binary size, and print the result tables.
#
# Usage:   benchmarks/run.sh [path-to-mylangc]     (default: ../bin/mylangc)
# Env:     CAP      command prefix that limits each compile and run, for example
#                   CAP="systemd-run --user --scope -p MemoryMax=4G -p MemorySwapMax=0 --quiet"
#          ROUNDS   number of measured rounds per program and toolchain (default 7)
#          BENCHES  space-separated subset of programs (default: all)
#          KEEP=1   keep the work directory
# Needs:   bash, awk, sort, /usr/bin/time (GNU), and gcc and/or rustc.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)

# ---------------------------------------------------------------- round mode
# One round, run inside ONE capped scope so the wrapper cost is outside the
# timings: for each program, for each toolchain (order rotated per round),
# compile, then run once.
if [ "${1:-}" = "--round" ]; then
  round=$2
  read -r -a tools <<< "$TOOLS"
  n=${#tools[@]}
  for b in $BENCHES; do
    for ((k = 0; k < n; k++)); do
      t=${tools[$(((k + round) % n))]}
      [ "$(cat "$WORK/status.$b.$t")" = ok ] || continue
      out=$WORK/r$round.$b.$t
      s=$(date +%s%N)
      build_ok=1
      case $t in
        c2) timeout 120 gcc -O2 -o "$out" "$HERE/src/$b.c" >/dev/null 2>&1 || build_ok=0 ;;
        c0) timeout 120 gcc -O0 -o "$out" "$HERE/src/$b.c" >/dev/null 2>&1 || build_ok=0 ;;
        r3) timeout 120 rustc -C opt-level=3 -o "$out" "$HERE/src/$b.rs" >/dev/null 2>&1 || build_ok=0 ;;
        r0) timeout 120 rustc -o "$out" "$HERE/src/$b.rs" >/dev/null 2>&1 || build_ok=0 ;;
        my) timeout 120 "$MYLANGC" --native "$HERE/src/$b.rl" -o "$out" >/dev/null 2>&1 || build_ok=0 ;;
      esac
      e=$(date +%s%N)
      [ $build_ok = 1 ] && [ -x "$out" ] || { echo "round $round: $b $t failed to build" >&2; continue; }
      cms=$(( (e - s) / 1000 ))   # microseconds
      s=$(date +%s%N)
      timeout 120 /usr/bin/time -f '%M' -o "$out.rss" "$out" > "$out.out" 2>/dev/null < /dev/null
      rc=$?
      e=$(date +%s%N)
      rms=$(( (e - s) / 1000 ))
      if [ $rc -ne 0 ] || ! cmp -s "$out.out" "$HERE/expected/$b.out"; then
        echo "round $round: $b $t gave a bad run (exit $rc)" >&2
        echo "$b $t" >> "$WORK/bad_runs"
        rm -f "$out" "$out.out" "$out.rss"; continue
      fi
      printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$b" "$t" "$cms" "$rms" "$(tail -n 1 "$out.rss")" \
        "$(wc -c < "$out")" >> "$WORK/data.tsv"
      rm -f "$out" "$out.out" "$out.rss"
    done
  done
  exit 0
fi

# ---------------------------------------------------------------- main mode
MYLANGC=${1:-$HERE/../bin/mylangc}
CAP=${CAP:-}
ROUNDS=${ROUNDS:-7}
BENCHES=${BENCHES:-"fib loopsum sieve sort collatz alloc"}
[ -x "$MYLANGC" ] || { echo "no compiler at $MYLANGC"; exit 2; }
MYLANGC=$(cd "$(dirname "$MYLANGC")" && pwd)/$(basename "$MYLANGC")
[ -x /usr/bin/time ] || { echo "/usr/bin/time (GNU time) is required"; exit 2; }

TOOLS=""
command -v gcc >/dev/null 2>&1 && TOOLS="$TOOLS c2 c0"
command -v rustc >/dev/null 2>&1 && TOOLS="$TOOLS r3 r0"
TOOLS="$TOOLS my"
TOOLS=${TOOLS# }
name_of() {
  case $1 in
    c2) echo "gcc -O2" ;; c0) echo "gcc -O0" ;; r3) echo "rustc opt-level=3" ;;
    r0) echo "rustc debug" ;; my) echo "mylangc" ;;
  esac
}

WORK=$(mktemp -d "${TMPDIR:-/tmp}/mylang-bench.XXXXXX")
export WORK MYLANGC TOOLS BENCHES HERE
: > "$WORK/data.tsv"

echo "== environment"
echo "date:      $(date -u +%Y-%m-%d)"
echo "cpu:       $(grep -m1 'model name' /proc/cpuinfo | sed 's/.*: //')"
echo "cores:     $(grep -c '^processor' /proc/cpuinfo) logical"
command -v gcc >/dev/null 2>&1 && echo "gcc:       $(gcc --version | head -n 1)"
command -v rustc >/dev/null 2>&1 && echo "rustc:     $(rustc --version)"
echo "mylangc:   $(head -n 1 "$HERE/../VERSION" 2>/dev/null || echo unknown)"
echo "kernel:    $(uname -sr)"
echo "load avg at start (1/5/15 min): $(cut -d' ' -f1-3 /proc/loadavg)"
echo "cap:       ${CAP:-none}   rounds: $ROUNDS"
echo

echo "== correctness (one build and one run per program and toolchain)"
for b in $BENCHES; do
  for t in $TOOLS; do
    ext=$(case $t in c2|c0) echo c ;; r3|r0) echo rs ;; my) echo rl ;; esac)
    src=$HERE/src/$b.$ext
    out=$WORK/chk.$b.$t
    st=ok
    case $t in
      c2) $CAP timeout 120 gcc -O2 -o "$out" "$src" >/dev/null 2>&1 || st="compile failed" ;;
      c0) $CAP timeout 120 gcc -O0 -o "$out" "$src" >/dev/null 2>&1 || st="compile failed" ;;
      r3) $CAP timeout 120 rustc -C opt-level=3 -o "$out" "$src" >/dev/null 2>&1 || st="compile failed" ;;
      r0) $CAP timeout 120 rustc -o "$out" "$src" >/dev/null 2>&1 || st="compile failed" ;;
      my) $CAP timeout 120 "$MYLANGC" --native "$src" -o "$out" > "$out.log" 2>&1 \
            && grep -q '^Native: ' "$out.log" && [ -x "$out" ] || st="compile failed" ;;
    esac
    if [ "$st" = ok ]; then
      $CAP timeout 120 "$out" > "$out.out" 2>/dev/null < /dev/null
      rc=$?
      if [ $rc -eq 124 ]; then st="timeout"
      elif [ $rc -ne 0 ]; then st="crash (exit $rc)"
      elif ! cmp -s "$out.out" "$HERE/expected/$b.out"; then st="wrong answer"
      fi
    fi
    printf '%s' "$st" > "$WORK/status.$b.$t"
    printf '  %-8s %-18s %s\n' "$b" "$(name_of $t)" "$st"
    rm -f "$out" "$out.out" "$out.log"
  done
done
echo

echo "== measuring: $ROUNDS rounds, one measurement at a time, toolchain order rotated each round"
for ((r = 0; r < ROUNDS; r++)); do
  echo "  round $((r + 1))/$ROUNDS  (load avg $(cut -d' ' -f1 /proc/loadavg))"
  $CAP bash "$0" --round "$r"
done
echo "load avg at end (1/5/15 min): $(cut -d' ' -f1-3 /proc/loadavg)"
echo
[ -s "$WORK/bad_runs" ] && { echo "WARNING: some measured runs failed or printed a different output:"; sort "$WORK/bad_runs" | uniq -c; echo; }

# ---------------------------------------------------------------- summary
for t in $TOOLS; do echo "$t $(name_of $t)"; done > "$WORK/names.txt"
for b in $BENCHES; do for t in $TOOLS; do echo "$b $t $(cat "$WORK/status.$b.$t" | tr ' ' '_')"; done; done > "$WORK/status.txt"

awk -v benches="$BENCHES" -v tools="$TOOLS" -v namesf="$WORK/names.txt" -v statusf="$WORK/status.txt" '
function med(key,   n, i, j, tmp, a) {
  n = cnt[key]
  for (i = 1; i <= n; i++) a[i] = v[key, i]
  for (i = 2; i <= n; i++) { tmp = a[i]; j = i - 1; while (j >= 1 && a[j] > tmp) { a[j+1] = a[j]; j-- } a[j+1] = tmp }
  lo[key] = a[1]; hi[key] = a[n]
  return (n % 2) ? a[(n+1)/2] : (a[n/2] + a[n/2+1]) / 2
}
function cell(b, t, m, kind,   key, st) {
  st = status[b, t]
  if (st != "ok") { gsub("_", " ", st); return st }
  key = m SUBSEP b SUBSEP t
  if (!(key in cnt)) return "no data"
  if (kind == "range") return sprintf("%.0f [%.0f-%.0f]", med(key)/1000, lo[key]/1000, hi[key]/1000)
  if (kind == "ms1")   return sprintf("%.1f [%.1f-%.1f]", med(key)/1000, lo[key]/1000, hi[key]/1000)
  if (kind == "mib")   return sprintf("%.1f [%.1f-%.1f]", med(key)/1024, lo[key]/1024, hi[key]/1024)
  if (kind == "kib")   return sprintf("%.0f", med(key)/1024)
}
function table(title, m, kind,   i, j, line) {
  print "### " title "\n"
  line = "| program |"; sep = "|---|"
  for (j = 1; j <= nt; j++) { line = line " " name[T[j]] " |"; sep = sep "---|" }
  print line; print sep
  for (i = 1; i <= nb; i++) {
    line = "| " B[i] " |"
    for (j = 1; j <= nt; j++) line = line " " cell(B[i], T[j], m, kind) " |"
    print line
  }
  print ""
}
function ratio(title, num, den,   i, key1, key2, line) {
  print "### " title "\n"
  print "| program | ratio (median run time) |\n|---|---|"
  for (i = 1; i <= nb; i++) {
    key1 = "run" SUBSEP B[i] SUBSEP num; key2 = "run" SUBSEP B[i] SUBSEP den
    if (status[B[i], num] != "ok") line = status[B[i], num]
    else if (!(key2 in cnt) || status[B[i], den] != "ok") line = "n/a"
    else line = sprintf("%.1fx", med(key1) / med(key2))
    gsub("_", " ", line)
    print "| " B[i] " | " line " |"
  }
  print ""
}
BEGIN {
  nb = split(benches, B, " "); nt = split(tools, T, " ")
  while ((getline l < namesf) > 0) { k = index(l, " "); name[substr(l, 1, k-1)] = substr(l, k+1) }
  while ((getline l < statusf) > 0) { split(l, p, " "); status[p[1], p[2]] = p[3] }
}
{ for (f = 3; f <= 6; f++) { m = (f==3) ? "compile" : (f==4) ? "run" : (f==5) ? "rss" : "size"
    key = m SUBSEP $1 SUBSEP $2; cnt[key]++; v[key, cnt[key]] = $f } }
END {
  table("Compile time, wall clock, ms: median [min-max]", "compile", "range")
  table("Run time, wall clock, ms: median [min-max]", "run", "range")
  table("Peak memory of the run (max RSS), MiB: median [min-max]", "rss", "mib")
  table("Output binary size, KiB (median)", "size", "kib")
  if (("my" in dummy) || 1) {
    ratio("Run time of mylangc / gcc -O2", "my", "c2")
    ratio("Run time of mylangc / gcc -O0", "my", "c0")
  }
}' "$WORK/data.tsv" | tee "$WORK/summary.md"

if [ "${KEEP:-0}" = 1 ]; then echo "work directory kept: $WORK"; else rm -f "$WORK"/* 2>/dev/null; rmdir "$WORK" 2>/dev/null; fi
