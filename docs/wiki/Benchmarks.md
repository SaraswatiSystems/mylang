# Benchmarks

[Home](index.md) · Next: [Self-hosting](Self-Hosting.md)

This page is a copy of `benchmarks/RESULTS.md` in the release folder. The programs and the script that produced the numbers are in `benchmarks/`; run `benchmarks/run.sh` to measure on your own machine.

MyLang 0.1.0-preview (`mylangc`) against C (gcc) and Rust (rustc) on six small
CPU-bound programs. Every number below comes from one run of `benchmarks/run.sh`
(7 rounds), made from a fresh copy of the release folder.

## Method

- Each program is written with the same algorithm in MyLang, C and Rust, in plain
  style, using 64-bit integers and a checksum printed at the end.
- A toolchain counts for a program only if its output equals
  `benchmarks/expected/<name>.out` (C and Rust agreed on every one). All 30 program and
  toolchain pairs printed the expected output; none was wrong or crashed.
- Each round compiles and runs every program once per toolchain, in a rotated
  toolchain order. Tables show median [min-max] over 7 rounds. Compile time and
  run time are wall clock. Peak memory is max RSS from GNU `time`. Binary size is
  the size of the file written.
- Each round ran inside one scope capped at 4 GB with no swap, so the cost of the
  cap wrapper is in none of the timings. One measurement at a time.

## Programs

| name | what it does | size |
|---|---|---|
| fib | recursive Fibonacci | fib(43) |
| loopsum | nested loops summing `(i*j) % 7` | 40000 x 40000 |
| sieve | prime sieve over a growable array of 8-byte integers, filled by `push` in MyLang and zero-filled in C and Rust | primes up to 30,000,000 |
| sort | insertion sort of values from a linear congruential generator, kept below 1000 | 80,000 values |
| collatz | total Collatz steps for every start below the limit, and the longest | starts below 4,000,000 |
| alloc | 200 rounds, each pushes 1,000,000 integers onto a new growable array and sums them | 200,000,000 pushes |

On the machine used, the gcc -O2 run times are 0.13 s (alloc) to 0.77 s (loopsum).
alloc is below the 0.2 s target because the never-free memory of 200 rounds
already reaches 1.5 GB in `mylangc`; more rounds would not fit in the 4 GB cap.

## Environment

- CPU: AMD Ryzen 9 9950X 16-Core Processor, 32 logical cores
- gcc (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0; rustc 1.93.1 (01f6ddf75 2026-02-11)
- Linux 6.11.0-17-generic, x86-64; MyLang 0.1.0-preview
- Go was not installed and was not used.
- **The machine was shared with other workloads during the run**. Load average was 3.0 to 3.6 on 32 logical cores during
  the measured rounds (3.12, 2.84, 2.47 at the start; 3.34, 3.18, 2.81 at the end).
  Repeated runs agree closely: most ranges are within a few percent of the median.
  The one wide range is rustc opt-level=3 on sort (320 to 555 ms, median 321), a
  single slow round. Compile times of 7 to 60 ms have ranges of 1 to 4 ms, so
  differences of a few milliseconds there should not be read as real.

## Results

### Compile time, wall clock, ms: median [min-max]

| program | gcc -O2 | gcc -O0 | rustc opt-level=3 | rustc debug | mylangc |
|---|---|---|---|---|---|
| fib | 32 [30-33] | 17 [16-20] | 54 [50-56] | 49 [44-53] | 8 [7-8] |
| loopsum | 21 [20-42] | 17 [16-18] | 58 [53-62] | 50 [47-56] | 7 [7-9] |
| sieve | 23 [21-25] | 19 [18-20] | 64 [60-66] | 54 [51-56] | 9 [8-9] |
| sort | 26 [24-26] | 19 [18-20] | 69 [65-72] | 55 [52-58] | 10 [9-10] |
| collatz | 22 [21-23] | 17 [16-18] | 55 [51-57] | 49 [47-52] | 8 [8-9] |
| alloc | 24 [24-26] | 18 [17-18] | 64 [62-68] | 53 [50-56] | 8 [8-9] |

### Run time, wall clock, ms: median [min-max]

| program | gcc -O2 | gcc -O0 | rustc opt-level=3 | rustc debug | mylangc |
|---|---|---|---|---|---|
| fib | 390 [387-412] | 1300 [1260-1336] | 677 [654-710] | 1569 [1536-1614] | 4127 [4089-4255] |
| loopsum | 766 [764-800] | 925 [892-935] | 864 [838-877] | 4501 [4424-4611] | 2342 [2328-2422] |
| sieve | 232 [214-249] | 275 [267-288] | 239 [225-269] | 780 [739-850] | 701 [684-729] |
| sort | 300 [299-303] | 1211 [1177-1229] | 321 [320-555] | 20853 [20467-21226] | 9147 [8887-9234] |
| collatz | 581 [580-605] | 671 [661-698] | 348 [337-351] | 2070 [2061-2154] | 2119 [2110-2211] |
| alloc | 133 [132-138] | 253 [247-264] | 156 [149-158] | 2431 [2404-2501] | 1321 [1255-1328] |

### Peak memory of the run (max RSS), MiB: median [min-max]

| program | gcc -O2 | gcc -O0 | rustc opt-level=3 | rustc debug | mylangc |
|---|---|---|---|---|---|
| fib | 1.1 [1.1-1.5] | 1.1 [1.1-1.1] | 1.8 [1.8-2.0] | 1.8 [1.7-1.8] | 0.3 [0.3-0.3] |
| loopsum | 1.1 [1.1-1.1] | 1.1 [1.1-1.5] | 1.8 [1.8-1.8] | 1.7 [1.7-1.7] | 0.3 [0.3-0.3] |
| sieve | 229.9 [229.4-230.1] | 230.1 [229.6-230.1] | 230.2 [230.0-230.5] | 230.5 [230.0-230.7] | 228.5 [228.2-228.8] |
| sort | 1.9 [1.9-1.9] | 1.9 [1.9-1.9] | 2.5 [2.5-2.5] | 2.5 [2.5-2.5] | 0.5 [0.3-0.5] |
| collatz | 1.1 [1.1-1.5] | 1.1 [1.1-1.5] | 1.7 [1.7-1.7] | 1.7 [1.7-1.7] | 0.3 [0.3-0.3] |
| alloc | 9.1 [8.9-9.1] | 9.1 [8.9-9.1] | 9.5 [9.5-9.5] | 9.3 [9.2-9.5] | 1526.0 [1525.8-1526.5] |

### Output binary size, KiB (median)

| program | gcc -O2 | gcc -O0 | rustc opt-level=3 | rustc debug | mylangc |
|---|---|---|---|---|---|
| fib | 16 | 16 | 3802 | 3804 | 12 |
| loopsum | 16 | 16 | 3802 | 3805 | 12 |
| sieve | 16 | 16 | 3802 | 3811 | 13 |
| sort | 16 | 16 | 3803 | 3814 | 14 |
| collatz | 16 | 16 | 3802 | 3806 | 13 |
| alloc | 16 | 16 | 3803 | 3811 | 13 |

### Run time of mylangc / gcc -O2

| program | ratio (median run time) |
|---|---|
| fib | 10.6x |
| loopsum | 3.1x |
| sieve | 3.0x |
| sort | 30.5x |
| collatz | 3.6x |
| alloc | 9.9x |

### Run time of mylangc / gcc -O0

| program | ratio (median run time) |
|---|---|
| fib | 3.2x |
| loopsum | 2.5x |
| sieve | 2.5x |
| sort | 7.6x |
| collatz | 3.2x |
| alloc | 5.2x |

## Reading

- **Run time.** `mylangc` programs were slower than `gcc -O2` on all six
  programs: 3.0x (sieve) to 30.5x (sort) as the median ratio, with fib at 10.6x
  and alloc at 9.9x. Against `gcc -O0` they were slower on all six as well: 2.5x
  (loopsum, sieve) to 7.6x (sort). Against rustc debug, `mylangc` was slower on fib (4127 ms
  and 1569 ms), faster on loopsum, sieve, sort and alloc, and level on collatz
  (2119 ms and 2070 ms).
- **Memory.** On five programs `mylangc` used the same or less memory than the
  others (0.3 to 0.5 MiB against 1.1 to 2.5 MiB, because it links no C library;
  sieve is 228.5 MiB against about 230 MiB). On alloc it used 1526 MiB against 9
  MiB. This is because compiled MyLang programs never free memory: the 200 arrays
  of 1,000,000 integers are all kept until the program exits, while the C and Rust
  programs release each array after its round.
- **Compile time and binary size.** `mylangc` compiled in 7 to 10 ms against 17 to
  32 ms for gcc and 49 to 69 ms for rustc, and its executables are 12 to 14 KiB
  against 16 KiB for gcc and about 3.8 MiB for rustc. This is expected from a
  compiler that does no optimisation and links no C library. It says nothing about
  how it would compare if it did.
- **Scope.** These are six micro-benchmarks written in the subset of the language
  that works in this preview, with integer arithmetic only. They say nothing about
  real programs.

## Limits found while sizing the benchmarks

- A sieve over 40,000,000 elements (a `Vec` past 2^25 elements, 256 MiB of
  element storage) compiled with `mylangc` and then crashed with a segmentation
  fault at run time; 33,554,432 elements ran correctly. The benchmark uses
  30,000,000. This was found while sizing the programs and is not part of the
  automated run; to reproduce, change the size in `src/sieve.rl` to 40000000.
