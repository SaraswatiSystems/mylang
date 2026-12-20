# Self-hosting

[Home](index.md) · Next: [Roadmap](Roadmap.md)

The compiler is written in MyLang. `compiler/mylangc.rl` is its whole source in
one file, and `bin/mylangc` is what you get when the compiler compiles that
file. This is the main result of the release.

## Check it yourself

From the release folder:

```sh
./bin/mylangc --native compiler/mylangc.rl -o mylangc.new 2> /dev/null
sha256sum bin/mylangc mylangc.new
```

The two checksums are the same. The run prints about 4 MB of debug lines to
standard error, which the command discards, and one line, `Native:
mylangc.new`, to standard output.

## What was measured

| What | Measured |
|---|---|
| Source | one file, 68,749 lines, 3.3 MB |
| Compiler binary | 19,449,076 bytes, static, Linux x86-64 |
| Generations built for this release | 3, all byte-identical |
| Peak memory per build | about 3.5 GB |
| Time per build | between 5 and 6 minutes on the test machine |

The first generation was built by the previous compiler binary, the second by
the first, and the third by the second. All three have the same SHA-256, the
one in `VERSION` and `SHA256SUMS`.

## How it compiles

```
source text -> tokens -> syntax tree -> intermediate representation
            -> x86-64 machine code -> static ELF executable
```

Every step is in `compiler/mylangc.rl`. There is no separate assembler or
linker: the compiler writes the bytes of the executable itself, and the result
does not link a C library. There is no type-checking step and no optimiser on
this path.

## What this does and does not show

It shows that the compiler handles a 68,749-line program correctly enough to
reproduce itself exactly, and that the binary you were given corresponds to
the source you were given.

It does not show that the compiler is correct on other programs. The compiler
is written in the part of the language that works. Most of the example
programs outside that part fail; see [Limits](Limits.md) and
[KNOWN_ISSUES.md](https://github.com/SaraswatiSystems/mylang/blob/main/KNOWN_ISSUES.md).

## Where the first compiler came from

A self-hosting compiler needs an earlier compiler to build it the first time.
For MyLang that was a separate seed compiler written in Rust, which emits C
that is then compiled with gcc. The seed is not part of this release and is
not supported. Everything in this release is built by `bin/mylangc` itself.
