# Known issues in MyLang 0.1.0-preview

This is a preview of a self-hosting compiler. It is not a version 1 and it is
not ready for real programs. Everything below was measured on the compiler in
this release unless a line says otherwise.

## What the compiler does not do

- **No type checking.** The native compiler does not check types. A program
  with a type error is usually compiled anyway and then prints a wrong answer
  or crashes.
- **No ownership or borrow checking.** Examples with names such as
  `borrow_check`, `lifetimes` and `ownership_demo` are in `examples/` because
  they compile and print the expected output. The compiler does not enforce
  the rules those names suggest.
- **Memory is never freed.** Compiled programs allocate and never release.
  A long-running program grows until it is stopped.
- **No standard library.** A line such as `import std.mem.Box` is accepted and
  ignored. Only the built-in functions and types are available. (The compiler
  looks for the file under `/usr/local/lib/mylang/std/`, which this release
  does not provide, and carries on when it is not there.)
- **Linux x86-64 only.** The compiler writes a static ELF executable. There is
  no other target.

## How much of the language works

The project keeps 117 example programs. On 2026-12-20 the compiler in this
release was run on all of them and each output was compared with a stored
expected output:

| Result | Programs |
|---|---|
| Compiles and prints the expected output | 33 |
| Compiles and prints a wrong answer, with no error | 8 |
| Compiles, then the program crashes | 69 |
| Does not compile | 5 |
| Compiles and runs, but has no stored expected output to compare | 2 |

Of the 33, the checking tool marks 6 as right by accident: `closures`,
`collections`, `iterators`, `modules`, `panic_system` and `traits`. They are
not shipped. The other 27 are in `examples/`.

37 of the 69 crashing programs import the standard library. The import is
ignored (see above), so the program compiles and then crashes when it runs.
On a machine where the project's own standard-library sources are installed,
those 37 fail at compile time instead, and the 2 programs without an expected
output do not compile either. The 33 working and 8 wrong-answer programs are
the same in both cases.

## Programs that print a wrong answer silently

These eight example programs compile without an error and print output that
differs from the expected output. They are not shipped:

`const_generics`, `cryptography`, `design_patterns`, `event_system`,
`game_ecs`, `raytracer`, `result_chaining`, `state_machine`.

Two specific wrong-answer bugs are known and reproduce on this compiler:

- An `f64` held inside an enum, `Option` or `Result` prints as a large integer
  (for example `2.5` prints as `4612811918334230528`).
- A `&String` passed to a method whose parameter is `&str` arrives as a string
  of length 1. Passing it to a free function, or calling `.as_str()` first,
  works.

Many more constructs compile without an error and then do nothing or give a
wrong value: calls to functions the compiler does not have (`min`, `abs`,
`sqrt`, `v.sort()` and others) return 0, a string literal stored in a `String`
field prints empty, and a trait method called through a generic bound returns
0. [docs/wiki/Limits.md](docs/wiki/Limits.md) lists each one that was tested, with the
code that shows it.

Treat any output from a program outside `examples/` and `docs/wiki/snippets/` as
unverified.

## Speed and memory of compiled programs

There is no optimiser. On six small integer programs the compiled output ran
3 to 30 times slower than `gcc -O2`. A program that allocates in a loop keeps
all of it: 200 million pushes used 1.5 GB where the C version used 9 MB. A
growable array of 40 million integers crashed at run time; 30 million worked.
See `benchmarks/RESULTS.md`.

## Rough edges in the compiler itself

- **Debug output.** Every compile prints dozens of internal lines beginning
  `DBG[nca]`, `TASK19` or `GD-`. They are harmless. The last line,
  `Native: <name>`, means an executable was written.
- **Error messages are minimal.** A syntax error prints `parse errors:` and a
  count, with no line number. A missing input file prints
  `error: could not read file`. Both exit with status 1.
- **No `--version` or `--help`.** Running the compiler with anything other
  than `--native FILE [-o OUTPUT]` prints a usage line.
- **Temporary files.** The compiler writes `/tmp/mylangc.bun_req` and
  `/tmp/mylangc.syms` while it runs, and writes to `/tmp/mylangc_out` when no
  `-o` is given. Two compiles running at the same time share those files.
- **Memory use is not bounded.** The 27 shipped examples each compile inside a
  4 GB limit. An earlier version of the compiler was seen to use 89 GB on one
  input (2026-09-28). Run the compiler on untested input under a memory limit;
  the README gives a command.

## Building the compiler from source

The executable in `bin/` is produced by the compiler compiling its own source.
The first compiler in that chain is built by a separate seed compiler written
in Rust, which emits C that is repaired by scripts and compiled with gcc. That
seed path is not part of this release and is not supported.
