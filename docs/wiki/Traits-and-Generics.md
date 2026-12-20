# Traits and generics

[Home](index.md) · Next: [Collections](Collections.md)

Only the simple parts of traits and generics work. Read the limits at the end of this page before you build on them.

## Traits

A trait declares methods. `impl Trait for Type` provides them. A trait method can have a default body; a type can override it.

File `docs/wiki/snippets/traits-and-generics_01.rl`:

```rust
trait Speak {
    fn say(&self) -> i32
    fn twice(&self) -> i32 {
        self.say() * 2
    }
}

struct Dog {
    age: i32,
}

struct Cat {
    age: i32,
}

impl Speak for Dog {
    fn say(&self) -> i32 {
        9 + self.age
    }
}

impl Speak for Cat {
    fn say(&self) -> i32 {
        20 + self.age
    }
    fn twice(&self) -> i32 {
        -1
    }
}

fn main() {
    let d = Dog { age: 4 }
    let c = Cat { age: 1 }
    println(d.say())
    println(d.twice())
    println(c.say())
    println(c.twice())
}
```

Output:

```
13
26
21
-1
```

Here `d.twice()` uses the default body (13 * 2) and `c.twice()` uses the override.

## Generic functions

A function can take a type parameter, with or without a bound. This works when the argument is an integer.

File `docs/wiki/snippets/traits-and-generics_02.rl`:

```rust
fn ident<T>(x: T) -> T {
    x
}

fn bigger<T: PartialOrd>(a: T, b: T) -> T {
    if a > b { a } else { b }
}

fn main() {
    println(ident(5))
    println(bigger(3, 9))
    println(bigger(9, 3))
}
```

Output:

```
5
9
9
```

## Generic structs

File `docs/wiki/snippets/traits-and-generics_03.rl`:

```rust
struct Wrap<T> {
    v: T,
}

impl<T> Wrap<T> {
    fn new(x: T) -> Wrap<T> {
        Wrap { v: x }
    }

    fn get(&self) -> T {
        self.v
    }
}

struct Pair<A, B> {
    a: A,
    b: B,
}

impl<A, B> Pair<A, B> {
    fn first(&self) -> A {
        self.a
    }
}

fn main() {
    let w = Wrap { v: 42 }
    println(w.get())
    println(Wrap::new(5).v)
    let p = Pair { a: 1, b: 2 }
    println(p.first())
    println(p.b)
}
```

Output:

```
42
5
1
2
```

## What does not work

- **Calling a trait method through a generic bound.** In `fn show<T: Speak>(t: T) -> i32 { t.say() }` the call `t.say()` returns 0, whatever `t` is. Call trait methods on a value of a known struct type instead.
- **Calling through `dyn`.** A local `let a: &dyn Speak = ...` can call `a.say()`, but a function parameter of type `&dyn Speak` returns 0 when you call a method on it.
- **Generic types holding strings.** `Wrap { v: "str" }` prints a large number when you read `v`. Integers work.
- **Operator overloading.** `impl Add for A` followed by `a + b` crashes the program.

The failing programs are listed in [limits](Limits.md).

Next: [Collections](Collections.md).
