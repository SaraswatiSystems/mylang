# Getting started

[Home](index.md) · Next: [Basics](Basics.md)

## Install

There is no installer. Unpack the release anywhere. You need Linux on x86-64. The compiler is `./bin/mylangc`. It writes a static executable and needs no assembler, linker or C compiler.

## Hello, world

File `docs/wiki/snippets/getting-started_01.rl`:

```rust
fn main() {
    println("Hello, world!")
}
```

Output:

```
Hello, world!
```

A program starts at `fn main()`. `println` prints its argument and a newline. Statements do not need semicolons.

Compile and run:

```sh
./bin/mylangc --native docs/wiki/snippets/getting-started_01.rl -o hello
./hello
```

The `--native` flag is required. `-o` names the output file.

## Print without a newline, and other types

`print` does not add a newline. `println` accepts integers, booleans and strings.

File `docs/wiki/snippets/getting-started_02.rl`:

```rust
fn main() {
    print("one ")
    print("two ")
    println("three")
    println(2026)
    println(true)
}
```

Output:

```
one two three
2026
true
```

## Reading the compiler's output

Every compile prints about twenty internal lines before it finishes. They start with `DBG[nca]`, `TASK` or `GD-`. Ignore them. The last line is what matters:

```
Native: hello
```

That line means an executable was written. If the last line is anything else, there is no new executable. Check the exit status of the compiler too: it is 0 on success and 1 on failure.

A syntax error prints `parse errors:`, a count, and the line and column of each error:

```
parse errors:
2

1:11: expected ':', found '
'
```

A file that does not exist prints `error: could not read file`.

The compiler does not report type errors, unknown functions or unknown methods. A program that uses a function the compiler does not have still compiles, and the call returns 0. See [What does not work yet](Limits.md).

## Run under a memory limit

The compiler's memory use is not bounded. On a program you wrote yourself, run it under a limit. With systemd:

```sh
systemd-run --user --scope -p MemoryMax=4G -p MemorySwapMax=0 --quiet \
  timeout 60 ./bin/mylangc --native program.rl -o program
```

Run the program you built the same way. The programs in these docs compile in well under 4 GB.

## Check the examples and these docs

```sh
./check_examples.sh
./check_docs.sh
```

Both accept the path of a compiler as an argument, and a `CAP` environment variable holding a command prefix, for example the `systemd-run` line above.

Next: [Basics](Basics.md).
