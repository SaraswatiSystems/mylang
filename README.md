# MyLang 0.1.0-preview

MyLang is an experimental systems language with a Rust-like syntax. This
release is a **self-hosting preview**: the compiler is written in MyLang and
compiles its own source to a byte-identical copy of itself.

That result is the point of this release. The language itself is far from
complete. Out of 117 example programs, the compiler builds 33 that print the
expected output; the rest fail to compile, crash, or print a wrong answer.
Read [KNOWN_ISSUES.md](KNOWN_ISSUES.md) before using it for anything.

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

## What works

- The compiler compiles itself. `bin/mylangc`, given `compiler/mylangc.rl`,
  writes an executable identical to `bin/mylangc` (see *Check the
  self-hosting claim* below).
- It compiles a subset of the language straight to a static Linux x86-64
  executable, with no assembler, linker or C compiler involved.
- The 27 programs in `examples/` compile and print the expected output.

## What is different

These are properties of this release that were measured, not goals.

- **No toolchain underneath.** Most low-level languages hand their output to
  LLVM, an assembler or a system linker. `mylangc` is one static executable
  that writes the final ELF file itself. Installing it is unpacking it.
- **No C library in the output.** Compiled programs are static executables
  that call the Linux kernel directly. `hello` is 11,616 bytes and depends on
  nothing.
- **The compiler is its own test.** Its whole source is one 68,749-line file
  that it compiles to a byte-identical copy of itself in about 6 minutes. One
  command and one checksum verify the binary you were given.
- **Small programs compile in milliseconds.** The six benchmark programs each
  compiled in 7 to 10 ms on the test machine, against 17 to 32 ms for gcc and
  49 to 69 ms for rustc.
- **Compiled programs are slow and memory-hungry.** On the same six programs
  the output ran 3 to 30 times slower than `gcc -O2` and 2.5 to 7.6 times
  slower than `gcc -O0`, and the allocation-heavy one used 1.5 GB where C used
  9 MB, because nothing is freed. [benchmarks/RESULTS.md](benchmarks/RESULTS.md)
  has the method and every number.
- **The documentation is tested.** Every program in `examples/` and `docs/wiki/`
  is compiled and run by a script in this folder, and the things that do not
  work are listed with the code that shows it.

None of this makes the language ready to use. See the next section.

## What does not

- No type checking and no borrow checking.
- Compiled programs never free memory.
- No standard library.
- 84 of the 117 example programs do not work, and 8 of those print a wrong
  answer with no error.

Details and the measured counts are in [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

## Learn the language

[docs/wiki/index.md](docs/wiki/index.md) is a guided tour of the part of the language
that works: basics, control flow, functions, structs, enums, traits,
collections and the built-in functions. Every program in it is in
`docs/wiki/snippets/` and is compiled and run by `./check_docs.sh`.
[docs/wiki/Limits.md](docs/wiki/Limits.md) lists what does not work, with the code that
shows it. Read it before writing a program of your own.

## Requirements

- Linux on x86-64.
- The examples were tested with each compile and each run limited to 4 GB of
  memory.
- Checking the self-hosting claim used 3.5 GB of memory at its peak and took
  about 6 minutes on the test machine. Allow 4 GB or more.

## Quick start

Verify the download, then compile and run hello-world:

```sh
sha256sum -c SHA256SUMS
cat examples/hello.rl
```

```rust
fn main() {
    println("Hello, world!")
}
```

```sh
./bin/mylangc --native examples/hello.rl -o hello
./hello
```

The compiler prints internal debug lines and ends with `Native: hello`. The
program prints:

```
Hello, world!
```

A larger example, a small in-memory database:

```sh
./bin/mylangc --native examples/mini_database.rl -o mini_database
./mini_database > out.txt
cmp out.txt examples/expected/mini_database.out && echo same
```

To check every shipped example:

```sh
./check_examples.sh
```

It prints `ok` for each program and ends with `passed 27, failed 0`.

## Run the compiler under a memory limit

The compiler's memory use is not bounded, and it does no checking that would
stop a bad program early. On input that is not in `examples/`, run it under a
limit. On a machine with systemd:

```sh
systemd-run --user --scope -p MemoryMax=4G -p MemorySwapMax=0 --quiet \
  timeout 60 ./bin/mylangc --native program.rl -o program
```

## Check the self-hosting claim

`compiler/mylangc.rl` is the compiler's own source in one file. Compile it
with the shipped compiler and compare the result with the shipped compiler:

```sh
./bin/mylangc --native compiler/mylangc.rl -o mylangc.new 2> /dev/null
sha256sum bin/mylangc mylangc.new
```

The two checksums are the same. The run prints about 4 MB of debug lines to
standard error, which the command above discards.

Measured for this release on 2026-12-20: the shipped compiler was built by
three successive generations of this step, and all three outputs were
byte-identical. Each run used about 3.5 GB of memory at its peak and took
between 5 and 6 minutes.

## Licence

MyLang is **source-available, not open source**. You may use it under either
the PolyForm Small Business License 1.0.0 ([LICENSE.md](LICENSE.md)) or the
PolyForm Noncommercial License 1.0.0
([LICENSE-NONCOMMERCIAL.md](LICENSE-NONCOMMERCIAL.md)), at your option. Any
other use needs a commercial licence from the licensor. [NOTICE](NOTICE) has
the full terms, and [CLA.md](CLA.md) covers contributions.

## Files

| Path | Contents |
|---|---|
| `bin/mylangc` | The compiler, a static Linux x86-64 executable |
| `compiler/mylangc.rl` | The compiler's source, as the single file it is built from |
| `examples/` | 27 programs that compile and print the expected output |
| `examples/expected/` | The expected output of each example |
| `check_examples.sh` | Compiles and runs every example and compares the output |
| `docs/wiki/` | Language guide, built-in reference and list of limits |
| `docs/wiki/snippets/` | Every program shown in the guide, with expected output |
| `check_docs.sh` | Compiles and runs every guide program and compares the output |
| `benchmarks/` | Six small programs in MyLang, C and Rust, the script that measures them, and the results |
| `KNOWN_ISSUES.md` | What does not work |
| `RELEASE_NOTES.md` | Notes for this release |
| `VERSION`, `MANIFEST`, `SHA256SUMS` | Version, file list and checksums |
