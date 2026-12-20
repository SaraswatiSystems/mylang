# FAQ

[Home](index.md)

**Can I use MyLang for a real project?**
No. Most programs outside the shipped examples do not work, there is no type
checking, and compiled programs never free memory.

**What does "self-hosting" mean here?**
The compiler is written in MyLang and compiles its own source to a
byte-identical copy of itself. See [Self-hosting](Self-Hosting.md).

**Which platforms are supported?**
Linux on x86-64 only.

**Do I need gcc, LLVM or a linker?**
No. `bin/mylangc` is one static executable and writes the final executable
itself.

**Why does the compiler print so many lines?**
They are internal debug lines on standard error. Add `2> /dev/null` to hide
them. The line `Native: <name>` on standard output means it wrote the file.

**My program compiled but prints nothing, or 0, or a huge number.**
The compiler accepts a lot of code it does not implement. A call to a function
it does not have returns 0, and floating-point values print as large integers.
Check [Limits](Limits.md).

**My program got a "parse errors" message with no line number.**
That is the only syntax error message there is. Cut the program down until it
compiles to find the line. `mut self` parameters and a turbofish inside call
arguments are common causes.

**Is the syntax the same as Rust?**
It is close, with differences: no semicolons are needed, `println(x)` is a
function, `match` arms use `->`, `!` is logical NOT and `~` is bitwise NOT.
Rust's rules about types, ownership and borrowing are not enforced.

**How do I know the docs are true?**
Every program in the wiki is in `docs/wiki/snippets/` with its expected output, and
`./check_docs.sh` compiles and runs all of them.

**Is it open source?**
No. It is source-available under the PolyForm Small Business or PolyForm
Noncommercial licence, at your option. See `NOTICE` in the release folder.

**Can the compiler use all my memory?**
Its memory use is not bounded. Run it under a limit on input you have not
tried before; [Getting started](Getting-Started.md) shows how.
