# Enums and match

[Home](index.md) · Next: [Traits and Generics](Traits-and-Generics.md)

## Enums

An enum lists its variants. A variant can carry values. You make one with `Enum::Variant` or `Enum::Variant(values)`, and take it apart with `match`. Each arm names the variant and gives names to the values it carries. Cover every variant: the compiler does not check, and a value that fits no arm runs the last arm (see [limits](Limits.md)).

File `docs/wiki/snippets/enums-and-match_01.rl`:

```rust
enum Shape {
    Circle(i32),
    Rect(i32, i32),
    Empty,
}

enum Color {
    Red,
    Green,
    Blue,
}

fn area(s: Shape) -> i32 {
    match s {
        Shape::Circle(r) -> r * r * 3,
        Shape::Rect(w, h) -> w * h,
        Shape::Empty -> 0,
    }
}

fn code(c: Color) -> i32 {
    match c {
        Color::Red -> 1,
        Color::Green -> 2,
        Color::Blue -> 3,
    }
}

fn main() {
    println(area(Shape::Circle(2)))
    println(area(Shape::Rect(3, 4)))
    println(area(Shape::Empty))
    println(code(Color::Green))
}
```

Output:

```
12
12
0
2
```

The same shape with a name for each command:

File `docs/wiki/snippets/enums-and-match_02.rl`:

```rust
enum Cmd {
    Add(i32, i32),
    Neg(i32),
}

fn run(c: Cmd) -> i32 {
    match c {
        Cmd::Add(a, b) -> a + b,
        Cmd::Neg(a) -> 0 - a,
    }
}

fn main() {
    let c = Cmd::Add(2, 3)
    println(run(c))
    println(run(Cmd::Neg(4)))
}
```

Output:

```
5
-4
```

**Limit:** if a variant carries an `f64`, the value comes out of `match` as a large integer. See [limits](Limits.md).

## Option

`Option<T>` is `Some(value)` or `None`. Take it apart with `match` or `if let`. `unwrap()` returns the value inside a `Some`. `is_some()` and `is_none()` work as `if` conditions.

File `docs/wiki/snippets/enums-and-match_03.rl`:

```rust
fn find(n: i32) -> Option<i32> {
    if n > 2 {
        Some(n * 10)
    } else {
        None
    }
}

fn main() {
    let a: Option<i32> = Some(7)
    println(a.unwrap())
    if let Some(x) = a {
        println(x)
    } else {
        println(-1)
    }
    let b = find(1)
    if let Some(y) = b {
        println(y)
    } else {
        println(-1)
    }
    match find(3) {
        Some(v) -> println(v + 1),
        None -> println(0),
    }
    if b.is_none() {
        println("b is none")
    }
}
```

Output:

```
7
7
-1
31
b is none
```

Do not pass an `Option` or `Result` straight to `println`: it prints a large number. Always take it apart first.

## Result and the ? operator

`Result<T, E>` is `Ok(value)` or `Err(error)`. The `?` operator returns the `Err` from the current function at once, or gives you the `Ok` value.

File `docs/wiki/snippets/enums-and-match_04.rl`:

```rust
fn div(a: i32, b: i32) -> Result<i32, String> {
    if b == 0 {
        return Err("div by zero")
    }
    Ok(a / b)
}

fn chain(a: i32, b: i32) -> Result<i32, String> {
    let q = div(a, b)?
    Ok(q + 1)
}

fn main() {
    match div(10, 2) {
        Ok(v) -> println(v),
        Err(e) -> println(e),
    }
    match div(1, 0) {
        Ok(v) -> println(v),
        Err(e) -> println(e),
    }
    match chain(10, 2) {
        Ok(v) -> println(v),
        Err(e) -> println(e),
    }
    match chain(1, 0) {
        Ok(v) -> println(v),
        Err(e) -> println(e),
    }
}
```

Output:

```
5
div by zero
6
div by zero
```

## while let

`while let Some(x) = v.pop()` repeats while `pop` returns a value.

File `docs/wiki/snippets/enums-and-match_05.rl`:

```rust
fn main() {
    let mut stack = vec![1, 2, 3]
    while let Some(top) = stack.pop() {
        println(top)
    }
    println(stack.len())
}
```

Output:

```
3
2
1
0
```

Next: [Traits and generics](Traits-and-Generics.md).
