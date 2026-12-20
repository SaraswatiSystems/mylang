# Roadmap

[Home](index.md) · Next: [FAQ](FAQ.md)

This release is a preview. It carries no dates and no promises. This page
lists what stands between it and a version 1, in the order the gaps hurt.

## What a version 1 needs

1. **A type checker on the native path.** Today a program with a type error
   compiles and misbehaves.
2. **No silently wrong output.** Eight of the 117 example programs print a
   wrong answer with no error, and [Limits](Limits.md) lists many smaller
   cases. Each needs either a fix or a compile error.
3. **Memory reclamation.** Compiled programs never free memory.
4. **A standard library.** `import std...` is ignored today.
5. **More of the language.** 69 example programs crash and 5 do not compile.
   The largest groups are missing library functions, iterator and `Option`
   adapters, dynamic dispatch, and parser gaps such as `mut self`.
6. **Error messages** with file, line and a description.
7. **A build from source without the seed compiler**, and a self-compile that
   needs less than 3.5 GB.

## What is not planned for the preview series

Other targets than Linux x86-64, an optimiser, and a package manager.
