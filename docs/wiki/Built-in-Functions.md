# Built-in functions

[Home](index.md) · Next: [What does not work yet](Limits.md)

This is the list of built-in functions and methods that were compiled, run and checked against the right answer. There is no standard library: `import std...` lines are accepted and ignored. If a name is not on this page, treat it as missing. A missing function or method compiles without an error and returns 0 (see [limits](Limits.md)).

Each example line is taken from the program under the table. Run the program to see all of its output.

## Printing and strings: `docs/wiki/snippets/builtins_01.rl`

| Name | What it does | Example | Result |
|---|---|---|---|
| `println(x)` | print `x` and a newline (integers, booleans, strings) | `println(n)` | `42` |
| `print(x)` | print `x`, no newline | `print("a")` | `a` |
| `format(fmt, ...)` | build a string; `{}` takes the next argument | `format("{}-{}", 1, 2)` | `1-2` |
| `{:>N}`, `{:<N}` in `format` | right or left align in `N` characters | `format("[{:>4}]", n)` | `[  42]` |
| `n.to_string()` | integer to string | `n.to_string()` | `42` |
| `s.len()` | length of a string | `s.len()` | `3` |
| `s.as_str()` | the string as a `&str` | `s.as_str()` | `hey` |
| `String::new()` | empty string | `let mut t = String::new()` | |
| `t.push_str(x)` | append a string literal | `t.push_str("yz")` | |

```rust
fn main() {
    let n = 42
    println(n)
    print("a")
    println("b")
    println(format("{}-{}", 1, 2))
    println(format("[{:>4}]", n))
    println(format("[{:<4}]", n))
    println(n.to_string())
    let s = "hey".to_string()
    println(s.len())
    println(s.as_str())
    let mut t = String::new()
    t.push_str("x")
    t.push_str("yz")
    println(t)
}
```

Output:

```
42
ab
1-2
[  42]
[42  ]
42
3
hey
xyz
```

## String tests: `docs/wiki/snippets/builtins_02.rl`

Use these as `if` conditions. Printing their result directly prints `1` instead of `true`.

| Name | What it does | Example |
|---|---|---|
| `s.substring(a, b)` | characters `a` up to `b` | `s.substring(1, 3)` gives `el` |
| `s.char_at(i)` | one character | `s.char_at(0)` gives `h` |
| `s.contains(x)` | `x` occurs in `s` | `if s.contains("ell")` |
| `s.starts_with(x)` | `s` begins with `x` | `if s.starts_with("he")` |
| `s.ends_with(x)` | `s` ends with `x` | `if s.ends_with("lo")` |
| `s.is_empty()` | length is 0 | `if e.is_empty()` |
| `a == b` | string equality | `if s == "hello"` |

```rust
fn main() {
    let s = "hello"
    println(s.len())
    println(s.substring(1, 3))
    println(s.char_at(0))
    if s.contains("ell") {
        println("contains")
    }
    if s.starts_with("he") {
        println("starts_with")
    }
    if s.ends_with("lo") {
        println("ends_with")
    }
    let e = ""
    if e.is_empty() {
        println("is_empty")
    }
    if s == "hello" {
        println("==")
    }
}
```

Output:

```
5
el
h
contains
starts_with
ends_with
is_empty
==
```

## Vec: `docs/wiki/snippets/builtins_03.rl`

| Name | What it does | Example | Result |
|---|---|---|---|
| `Vec::new()` | empty vector | `let mut v: Vec<i32> = Vec::new()` | |
| `vec![a, b]` | vector with values | `let w = vec![1, 2, 3]` | |
| `v.push(x)` | add at the end | `v.push(3)` | |
| `v.get(i)` | read position `i` | `v.get(0)` | `3` |
| `v[i]` | read position `i` | `v[0]` | `7` |
| `v.set(i, x)` | write position `i` | `v.set(0, 7)` | |
| `v.len()` | number of values | `v.len()` | `3` |
| `v.insert(i, x)` | insert at `i` | `v.insert(1, 5)` | |
| `v.pop()` | remove and return the last | `v.pop()` | `4` |
| `v.remove(i)` | remove and return position `i` | `v.remove(0)` | `7` |
| `v.clone()` | copy | `w.clone()` | |
| `v.is_empty()` | no values (use in `if`) | `if !w.is_empty()` | |
| `v.clear()` | remove all | `v.clear()` | |

```rust
fn main() {
    let mut v: Vec<i32> = Vec::new()
    v.push(3)
    v.push(4)
    println(v.get(0))
    v.set(0, 7)
    println(v[0])
    v.insert(1, 5)
    println(v.len())
    println(v.pop())
    println(v.remove(0))
    let w = vec![1, 2, 3]
    let c = w.clone()
    println(c.len())
    if !w.is_empty() {
        println("not empty")
    }
    v.clear()
    println(v.len())
}
```

Output:

```
3
7
3
4
7
3
not empty
0
```

## HashMap, Option, Result and casts: `docs/wiki/snippets/builtins_04.rl`

| Name | What it does | Example | Result |
|---|---|---|---|
| `HashMap::new()` | empty map | `let mut m = HashMap::new()` | |
| `m.insert(k, v)` | add or replace | `m.insert(1, 10)` | |
| `m.get(k)` | value, or 0 if missing | `m.get(1)` | `10` |
| `m.len()` | number of keys | `m.len()` | `1` |
| `m.contains_key(k)` | key is present (use in `if`) | `if m.contains_key(1)` | |
| `m.remove(k)` | delete a key | `m.remove(1)` | |
| `Some(x)`, `None` | an optional value | `let a: Option<i32> = Some(7)` | |
| `a.unwrap()` | the value inside `Some` | `a.unwrap()` | `7` |
| `a.is_some()`, `a.is_none()` | test (use in `if`) | `if a.is_some()` | |
| `Ok(x)`, `Err(e)` | a result | `let r: Result<i32, String> = Ok(5)` | |
| `x as T` | convert between numeric types | `3.9 as i32` | `3` |

```rust
fn main() {
    let mut m = HashMap::new()
    m.insert(1, 10)
    println(m.get(1))
    println(m.len())
    if m.contains_key(1) {
        println("contains_key")
    }
    m.remove(1)
    println(m.len())
    let a: Option<i32> = Some(7)
    println(a.unwrap())
    if a.is_some() {
        println("is_some")
    }
    let b: Option<i32> = None
    if b.is_none() {
        println("is_none")
    }
    let r: Result<i32, String> = Ok(5)
    if let Ok(x) = r {
        println(x)
    }
    println(3.9 as i32)
    println(7 as f64 / 2.0)
}
```

Output:

```
10
1
contains_key
0
7
is_some
is_none
5
3
3.5
```

## Not available

These were tried and do not work: `min`, `max`, `abs`, `sqrt` as functions; `parse_int`; `n.abs()`, `n.min(x)`, `n.max(x)`, `n.pow(x)`, `x.sqrt()` as methods; `s.to_uppercase()`, `s.to_lowercase()`, `s.trim()`, `s.find()`, `s.replace()`, `s.split()`, `s.repeat()`; `v.sort()`, `v.reverse()`, `v.swap()`, `v.first()`, `v.last()`, `v.contains()`, `v.iter()`; `a + b` on strings. See [limits](Limits.md).
