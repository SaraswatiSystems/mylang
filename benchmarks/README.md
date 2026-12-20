# Benchmarks

Six small CPU-bound programs, each written the same way in MyLang, C and Rust.
`run.sh` builds them with every toolchain it finds, checks that each one prints
the expected output, and then measures compile time, run time, peak memory and
binary size. The last measured results are in [RESULTS.md](RESULTS.md).

## Run it

```
benchmarks/run.sh [path-to-mylangc]
```

The compiler path defaults to `../bin/mylangc` relative to the script. The
default is 7 measured rounds, which takes about 15 minutes. Optional settings:

| Variable | Meaning |
|---|---|
| `CAP` | command prefix that limits each compile and run, as in `check_examples.sh` |
| `ROUNDS` | measured rounds per program and toolchain (default 7) |
| `BENCHES` | subset of programs, for example `BENCHES="fib sieve"` |
| `KEEP=1` | keep the work directory |

Example with a 4 GB memory cap on a systemd machine:

```
CAP="systemd-run --user --scope -p MemoryMax=4G -p MemorySwapMax=0 --quiet" benchmarks/run.sh
```

## What is needed

- bash, awk, sort and GNU `time` at `/usr/bin/time`
- `gcc` (built with `-O2` and `-O0`) and `rustc` (built with `-C opt-level=3`
  and with default debug settings). A toolchain that is not installed is left
  out of the tables. Go is not used.
- Linux x86-64, because `mylangc` writes x86-64 Linux executables

## Layout

- `src/<name>.rl`, `src/<name>.c`, `src/<name>.rs`: the programs
- `expected/<name>.out`: the output every toolchain must print. C and Rust
  were run and agreed before these files were written.
- `run.sh`: the harness

## Method in short

A program counts only if its output matches `expected/<name>.out` exactly. A
toolchain whose program does not compile, crashes, times out or prints
something else is reported as such in the tables and is not timed. Each
measured round compiles and runs every program once per toolchain, in a
different toolchain order each round. Each round runs inside one `CAP` scope,
so the cost of the wrapper is not part of the timings. Only one thing runs at a
time. Tables show the median and the minimum and maximum over the rounds.
