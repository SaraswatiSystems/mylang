# Structs

[Home](index.md) · Next: [Enums and Match](Enums-and-Match.md)

## Defining and using a struct

A struct groups named fields. You make one by writing the type name and the field values. Fields are read with `.`.

Methods go in an `impl` block. A method that takes `&self` reads the value. A function in the block without `self` is an associated function, called as `Type::name(...)`.

File `docs/wiki/snippets/structs_01.rl`:

```rust
struct Rect {
    w: i32,
    h: i32,
}

impl Rect {
    fn area(&self) -> i32 {
        self.w * self.h
    }

    fn square(side: i32) -> Rect {
        Rect { w: side, h: side }
    }

    fn scale(&self, k: i32) -> Rect {
        Rect { w: self.w * k, h: self.h * k }
    }
}

fn main() {
    let r = Rect { w: 3, h: 4 }
    println(r.area())
    println(r.w)
    let s = Rect::square(5)
    println(s.area())
    println(r.scale(2).area())
}
```

Output:

```
12
3
25
48
```

## Changing a struct

A method that changes the struct takes `&mut self`, and the variable must be `let mut`. You can also assign to a field directly.

File `docs/wiki/snippets/structs_02.rl`:

```rust
struct Counter {
    n: i32,
}

impl Counter {
    fn inc(&mut self) {
        self.n = self.n + 1
    }

    fn add(&mut self, k: i32) {
        self.n = self.n + k
    }
}

fn main() {
    let mut c = Counter { n: 0 }
    c.inc()
    c.inc()
    c.add(10)
    println(c.n)
    c.n = 100
    println(c.n)
}
```

Output:

```
12
100
```

## The other method syntax

MyLang also lets you write a method outside an `impl` block, as `fn Type.name(self)`.

File `docs/wiki/snippets/structs_03.rl`:

```rust
struct P {
    x: i32,
    y: i32,
}

fn P.sum(self) -> i32 {
    self.x + self.y
}

fn P.bump(&mut self) {
    self.x = self.x + 1
    self.y = self.y + 10
}

fn main() {
    let p = P { x: 1, y: 2 }
    println(p.sum())
    let mut q = P { x: 5, y: 6 }
    q.bump()
    println(q.x)
    println(q.y)
}
```

Output:

```
3
6
16
```

**Limit:** a method with a `mut self` parameter does not parse. Use `&mut self` or build and return a new value. See [limits](Limits.md).

## Nested structs and Vec of structs

File `docs/wiki/snippets/structs_04.rl`:

```rust
struct P {
    x: i32,
    y: i32,
}

struct Outer {
    inner: P,
    k: i32,
}

fn main() {
    let mut ps: Vec<P> = Vec::new()
    ps.push(P { x: 1, y: 2 })
    ps.push(P { x: 3, y: 4 })
    let mut t = 0
    for p in ps {
        t = t + p.x * p.y
    }
    println(t)
    println(ps[0].y)
    let o = Outer { inner: P { x: 7, y: 8 }, k: 1 }
    println(o.inner.y)
    println(o.k)
}
```

Output:

```
14
2
8
1
```

Note that the program reads `ps[0]` after the `for` loop used `ps`. Rust would refuse that; MyLang has no borrow checking and accepts it.

## String fields

For a `String` field, convert the value with `.to_string()` when you build the struct. Writing a string literal directly in the field prints an empty string (see [limits](Limits.md)).

File `docs/wiki/snippets/structs_05.rl`:

```rust
struct User {
    name: String,
    age: i32,
}

impl User {
    fn new(name: &str, age: i32) -> User {
        User { name: name.to_string(), age: age }
    }

    fn label(&self) -> String {
        format("{}:{}", self.name, self.age)
    }
}

fn main() {
    let u = User::new("amy", 4)
    println(u.name)
    println(u.name.len())
    println(u.label())
    let v = User { name: "bob".to_string(), age: 3 }
    println(v.name)
}
```

Output:

```
amy
3
amy:4
bob
```

One more known problem: passing a `String` as `&owned` to a *method* whose parameter is `&str` gives the method a string of length 1. Passing it to a free function works. See [limits](Limits.md).

Next: [Enums and match](Enums-and-Match.md).
