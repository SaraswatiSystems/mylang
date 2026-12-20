# MyLang 0.1.0-preview wiki

These pages teach the part of MyLang that works in this release. Every program in them was compiled with the `mylangc` in this folder and run, and the output shown is the output the program should print. The programs are in `docs/wiki/snippets/`; run `./check_docs.sh` to compile and run all of them yourself.

## Why MyLang exists

MyLang aims to be a systems language that fits how software is written today,
and to remove the weak points of the two languages most low-level code is
written in.

- **C** gives full control but checks almost nothing. Memory and type errors
  compile silently, behaviour is undefined in many ordinary cases, and a
  program depends on a separate assembler, linker, C library and build system.
- **Rust** adds the safety C lacks, at a price: long compile times, a large
  toolchain built on LLVM, large binaries, and a syntax and set of rules that
  take a long time to learn.

The aims of MyLang are:

- **Simple to read and write.** A syntax close to Rust's, without semicolons
  and with less ceremony.
- **Safe by default.** Types and memory use checked by the compiler, without
  the annotation burden.
- **Fast to build, with nothing underneath.** A compiler written in MyLang
  that turns source straight into an executable, with no C compiler,
  assembler, linker or C library, and that compiles in milliseconds.
- **One language for the whole program**, so that code is not prototyped in
  one language and rewritten in another.

**Where this preview stands against those aims.** The third is real and
measured: the compiler compiles itself, needs no other tool, compiled each
benchmark program in 7 to 10 ms and wrote executables of 12 to 14 KiB. The
syntax is in place for the part of the language that works. The safety aim is
not met: there is no type checking or memory safety yet. Most programs outside
the examples fail, and compiled programs are slow. This preview is published
to show the foundation and its exact state, not a finished language.

## Status in three lines

- The compiler compiles itself to a byte-identical copy of itself. That is the main result of this release.
- The language is far from finished: of 117 example programs, 33 print the right answer. Many things that look like they should work silently do nothing or print a wrong answer.
- There is no type checking, no borrow checking, and compiled programs never free memory.

Read [KNOWN_ISSUES.md](https://github.com/SaraswatiSystems/mylang/blob/main/KNOWN_ISSUES.md) for the full list and the measured numbers.

## Reading order

1. [Getting started](Getting-Started.md): unpack, compile and run a program, read the compiler's output, set a memory limit.
2. [Basics](Basics.md): values, variables, numbers, booleans, strings, printing.
3. [Control flow](Control-Flow.md): `if`, `while`, `for`, `loop`, `match`.
4. [Functions](Functions.md): functions and closures.
5. [Structs](Structs.md): structs and methods.
6. [Enums and match](Enums-and-Match.md): enums with data, `Option`, `Result`, `if let`.
7. [Traits and generics](Traits-and-Generics.md): the parts that work, and the parts that do not.
8. [Collections](Collections.md): `Vec`, `HashMap`, strings as collections.
9. [Built-in functions](Built-in-Functions.md): a reference list of what was tested.
10. [What does not work yet](Limits.md): read this before you write your own program.

About the release:

- [Self-hosting](Self-Hosting.md): the claim, how to check it, and what was measured.
- [Benchmarks](Benchmarks.md): measured against C and Rust on small programs.
- [Roadmap](Roadmap.md): what a version 1 still needs.
- [FAQ](FAQ.md)

## How to read the examples

- A program that is shown with an `Output` block was run, and the output matches. The file name under the heading is the file in `docs/wiki/snippets/`.
- Syntax follows Rust in most places, with differences you will see in the examples: no semicolons are needed, `println(x)` is a function and not a macro, `match` arms use `->`, `!` is logical NOT and `~` is bitwise NOT, and methods can be written `fn Type.method(self)` outside an `impl` block.
- If something is not on these pages, assume it does not work until you have tested it. The compiler usually gives no error for code it does not understand.
