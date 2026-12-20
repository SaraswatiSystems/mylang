# MyLang 0.1.0-preview release notes

Released 2026-12-20. This is the first public release. It is a preview, not a
version 1.

## What this release is

A compiler for MyLang, written in MyLang, that compiles its own source to a
byte-identical copy of itself. It runs on Linux x86-64 and writes static
executables directly, with no assembler, linker or C compiler.

## Why it exists

MyLang aims to be a systems language for today that removes the weak points of
C and Rust: C's lack of checking and its dependence on a separate toolchain,
and Rust's long compile times, heavy toolchain and steep learning curve. This
preview delivers one part of that aim, a small self-contained compiler that
builds itself and compiles in milliseconds. Safety and performance are not
there yet. The README has the longer version.

## What is in it

- `bin/mylangc`, the compiler.
- `compiler/mylangc.rl`, its source in one file. Compiling it with
  `bin/mylangc` reproduces `bin/mylangc` exactly.
- 27 example programs with their expected output, and a script that checks
  them.
- A language guide in `docs/wiki/` with 40 tested programs, a reference list of
  the built-in functions that were tested, and a list of what does not work.

## Measured for this release

- Self-hosting: three successive generations of the compiler built from
  `compiler/mylangc.rl` were byte-identical. Each build used about 3.5 GB of
  memory at its peak and took between 5 and 6 minutes.
- Examples: of the project's 117 example programs, 33 compile and print the
  expected output, 8 print a wrong answer with no error, 69 crash when run,
  5 do not compile and 2 have no expected output to compare. 27 of the 33 are
  shipped.

- Benchmarks: on six small integer programs, compiles took 7 to 10 ms and the
  compiled programs ran 3 to 30 times slower than `gcc -O2`. See
  `benchmarks/RESULTS.md`.

## What it is not

There is no type checking and no borrow checking, compiled programs never free
memory, there is no standard library, and most programs outside the shipped
examples do not work. `KNOWN_ISSUES.md` and `docs/wiki/Limits.md` have the details.
Do not use this release for anything that matters.

## Licence

Source-available, not open source: PolyForm Small Business License 1.0.0 or
PolyForm Noncommercial License 1.0.0, at your option. See `NOTICE`.

## What a version 1 still needs

A type-checked compiler, memory reclamation, no silently wrong output on the
example programs, a standard library, and a build from source that does not
depend on a separate seed compiler.
