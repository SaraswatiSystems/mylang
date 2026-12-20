# What does not work yet

[Home](index.md) · Next: [Benchmarks](Benchmarks.md)

This is a preview. Most of the language does not work yet, and the compiler often gives no warning. This page lists what was tried and failed. Every program below is in `docs/wiki/snippets/broken/`, with the observed behaviour in its first line. They are **not** run by `check_docs.sh`, and none of them is an example to copy.

The rule of thumb: if you write something that is not on the earlier pages, test it, and compare the output with the answer you expect. A program that compiles and prints something is not necessarily right.

## There are no checks

- **No type checking.** A wrong type is not an error.

File `docs/wiki/snippets/broken/no_type_check.rl` (does not work):

```rust
// Observed: compiles without any error. Prints "ran", then "true" for the bool that was set to 5.
fn main() {
    let x: i32 = "hello"
    println("ran")
    let y: bool = 5
    println(y)
}
```

- **No borrow or ownership checking.** Code that Rust would reject is accepted (see the end of the [structs page](Structs.md)).
- **Memory is never freed.** A compiled program allocates and never releases. A long-running loop grows until it is stopped:

File `docs/wiki/snippets/broken/memory_never_freed.rl` (does not work):

```rust
// Observed: the program prints 3000000 but its memory use grows with every turn of the loop,
// about 375 MB for 3000000 turns (37 MB for 300000). Nothing the loop builds is ever freed.
fn main() {
    let mut i = 0
    while i < 3000000 {
        let s = format("item number {} of the list", i)
        if s.len() == 0 {
            println("empty")
        }
        i = i + 1
    }
    println(i)
}
```

- **Unknown functions and methods are not errors.** The call compiles and returns 0, or does nothing.

File `docs/wiki/snippets/broken/unknown_function.rl` (does not work):

```rust
// Observed: compiles without an error. Every line prints 0: the functions do not exist and the call silently returns 0.
fn main() {
    println(missing(3))
    println(min(3, 4))
    println(max(3, 4))
    println(abs(-5))
    println(parse_int("123"))
    println(sqrt(16.0))
}
```

File `docs/wiki/snippets/broken/unknown_method.rl` (does not work):

```rust
// Observed: compiles without an error. Prints 3, 0, 0: sort() does nothing and last() / abs() return 0.
fn main() {
    let mut v = vec![3, 1, 2]
    v.sort()
    println(v.get(0))
    println(v.last())
    let n = 0 - 5
    println(n.abs())
}
```

- **Missing `match` arms are not errors.** A value that fits no arm runs the last arm.

File `docs/wiki/snippets/broken/match_missing_variant.rl` (does not work):

```rust
// Observed: prints 1 and 1. A value that fits no arm runs the last arm; the second line should not print 1.
enum E {
    A,
    B,
}

fn f(e: E) -> i32 {
    match e {
        E::A -> 1,
    }
}

fn main() {
    println(f(E::A))
    println(f(E::B))
}
```

- **Integers do not overflow.** An `i32` holds values larger than 2147483647.

File `docs/wiki/snippets/broken/int_overflow.rl` (does not work):

```rust
// Observed: prints 2147483648. An i32 does not wrap or stop at 2147483647.
fn main() {
    let big = 2147483647
    println(big + 1)
}
```

- **`import std...` is ignored.** There is no standard library.

File `docs/wiki/snippets/broken/import_std.rl` (does not work):

```rust
// Observed: the import line is accepted and ignored. Prints 6, but nothing from std is available.
import std.collections.HashMap

fn double(x: i32) -> i32 {
    x * 2
}

fn main() {
    println(double(3))
}
```

An import inside a function crashes the program:

File `docs/wiki/snippets/broken/import_in_function.rl` (does not work):

```rust
// Observed: prints 1, then the program crashes with a segmentation fault (exit status 139).
fn main() {
    println(1)
    import std.io
    println(2)
}
```

## Code that does not compile

The compiler stops with `parse errors:` and exits with status 1.

A `mut self` parameter:

File `docs/wiki/snippets/broken/mut_self.rl` (does not work):

```rust
// Observed: does not compile. The compiler prints "parse errors:" and exits with status 1.
struct B {
    n: i32,
}

impl B {
    fn add(mut self, k: i32) -> B {
        self.n = self.n + k
        self
    }
}

fn main() {
    let b = B { n: 1 }.add(2)
    println(b.n)
}
```

A turbofish call as an argument of another call:

File `docs/wiki/snippets/broken/turbofish_in_args.rl` (does not work):

```rust
// Observed: does not compile. The compiler prints "parse errors:" and exits with status 1.
fn size<T>() -> i32 {
    8
}

fn show(x: i32) {
    println(x)
}

fn main() {
    show(size::<i64>())
}
```

A turbofish call that does compile is not reliable either. This one prints 0 instead of 8:

File `docs/wiki/snippets/broken/turbofish_returns_zero.rl` (does not work):

```rust
// Observed: prints 0. The expected output is 8.
fn size<T>() -> i32 {
    8
}

fn main() {
    let t = size::<i64>()
    println(t)
}
```

## Code that compiles and crashes

A crash is a segmentation fault: the shell reports exit status 139.

File `docs/wiki/snippets/broken/string_plus.rl` (does not work):

```rust
// Observed: compiles, then the program crashes with a segmentation fault (exit status 139).
fn main() {
    let a = "foo".to_string()
    let b = "bar".to_string()
    let c = a + b
    println(c)
}
```

File `docs/wiki/snippets/broken/string_methods_crash.rl` (does not work):

```rust
// Observed: compiles, then the program crashes with a segmentation fault (exit status 139).
fn main() {
    let s = "hello"
    println(s.to_uppercase())
}
```

File `docs/wiki/snippets/broken/string_trim_crash.rl` (does not work):

```rust
// Observed: compiles, then the program crashes with a segmentation fault (exit status 139).
fn main() {
    let s = " hello "
    println(s.trim())
}
```

File `docs/wiki/snippets/broken/operator_overload.rl` (does not work):

```rust
// Observed: compiles, then the program crashes with a segmentation fault (exit status 139).
struct A {
    v: i32,
}

impl Add for A {
    fn add(self, o: A) -> A {
        A { v: self.v + o.v }
    }
}

fn main() {
    let a = A { v: 3 }
    let b = A { v: 4 }
    println((a + b).v)
}
```

## Code that compiles and prints a wrong answer

These are the dangerous ones: there is no error and no crash.

### Floating point

An `f64` held in an enum, an `Option` or a `Result` comes out as a large integer:

File `docs/wiki/snippets/broken/float_in_enum.rl` (does not work):

```rust
// Observed: prints 4612811918334230528 instead of 2.5 (the raw bits of the f64 as an integer).
enum Holder {
    Num(f64),
    Nothing,
}

fn main() {
    let o = Holder::Num(2.5)
    match o {
        Holder::Num(f) -> println(f),
        Holder::Nothing -> println("none"),
    }
}
```

File `docs/wiki/snippets/broken/float_in_option.rl` (does not work):

```rust
// Observed: prints 4612811918334230528 instead of 2.5.
fn main() {
    let o: Option<f64> = Some(2.5)
    if let Some(v) = o {
        println(v)
    }
}
```

Some `f64` results print as a large integer even when they are plain variables:

File `docs/wiki/snippets/broken/float_print_sum.rl` (does not work):

```rust
// Observed: prints 4599075939470750516 instead of 0.30000000000000004.
fn main() {
    let x = 0.1
    let y = 0.2
    println(x + y)
}
```

File `docs/wiki/snippets/broken/float_sqrt_method.rl` (does not work):

```rust
// Observed: prints 4616189618054758400 instead of 4.
fn main() {
    let x = 16.0
    let r = x.sqrt()
    println(r)
}
```

### Strings

Passing a `String` as `&owned` to a method whose parameter is `&str` gives the method a string of length 1. The same call to a free function is right:

File `docs/wiki/snippets/broken/string_ref_to_str_method.rl` (does not work):

```rust
// Observed: prints 1, then 3. The method receives the String as a string of length 1; the free function is right.
struct Name {
    s: String,
}

impl Name {
    fn show(&self, t: &str) -> i32 {
        t.len()
    }
}

fn show_free(t: &str) -> i32 {
    t.len()
}

fn main() {
    let n = Name { s: "abc".to_string() }
    let owned = "xyz".to_string()
    println(n.show(&owned))
    println(show_free(&owned))
}
```

A string literal written straight into a `String` field prints as empty. Use `.to_string()` on it:

File `docs/wiki/snippets/broken/struct_literal_string_field.rl` (does not work):

```rust
// Observed: prints an empty line and then 3. The expected output is bob, then 3.
struct S {
    name: String,
    n: i32,
}

fn main() {
    let a = S { name: "bob", n: 3 }
    println(a.name)
    println(a.n)
}
```

A string literal pushed straight into a `Vec<String>`:

File `docs/wiki/snippets/broken/vec_string_literal_push.rl` (does not work):

```rust
// Observed: prints an empty line (sometimes unreadable bytes) instead of yy.
fn main() {
    let mut v: Vec<String> = Vec::new()
    v.push("x")
    v.push("yy")
    println(v.get(1))
}
```

`push_str` of a `format` result inside a loop:

File `docs/wiki/snippets/broken/push_str_format_in_loop.rl` (does not work):

```rust
// Observed: prints garbage bytes and then a length of 8. The expected output is "0,1,2," and a length of 6.
fn main() {
    let mut s = String::new()
    let mut i = 0
    while i < 3 {
        let piece = format("{},", i)
        s.push_str(piece)
        i = i + 1
    }
    println(s)
    println(s.len())
}
```

A generic struct that holds a string:

File `docs/wiki/snippets/broken/generic_struct_string.rl` (does not work):

```rust
// Observed: prints 7, then a large number instead of str.
struct Wrap<T> {
    v: T,
}

fn main() {
    let b = Wrap { v: 7 }
    println(b.v)
    let a = Wrap { v: "str" }
    println(a.v)
}
```

Casting an integer to `char`:

File `docs/wiki/snippets/broken/cast_to_char.rl` (does not work):

```rust
// Observed: prints 65 instead of A.
fn main() {
    let n = 65
    println(n as u8 as char)
}
```

### Printing

A method that returns a boolean prints `1`, not `true`, when you pass it to `println`:

File `docs/wiki/snippets/broken/print_bool_from_method.rl` (does not work):

```rust
// Observed: prints 1 instead of true. Using the same call as an if condition is right.
fn main() {
    let s = "hello"
    println(s.contains("ell"))
}
```

An `Option` or `Result` cannot be printed:

File `docs/wiki/snippets/broken/print_option.rl` (does not work):

```rust
// Observed: prints a large number (an address). Option and Result values cannot be printed; take them apart with match or if let.
fn main() {
    let o: Option<i32> = Some(7)
    println(o)
}
```

### Collections

File `docs/wiki/snippets/broken/vec_contains.rl` (does not work):

```rust
// Observed: prints "no 2". The vector holds 2, so the expected output is "has 2".
fn main() {
    let v = vec![1, 2, 3]
    if v.contains(2) {
        println("has 2")
    } else {
        println("no 2")
    }
}
```

String literals as `HashMap` keys:

File `docs/wiki/snippets/broken/hashmap_literal_key.rl` (does not work):

```rust
// Observed: prints 0, 0, 2. The keys were inserted as string literals, so get() finds nothing (expected 1, 2, 2).
fn main() {
    let mut m: HashMap<String, i32> = HashMap::new()
    m.insert("a", 1)
    m.insert("b", 2)
    let k = "b"
    println(m.get("a"))
    println(m.get(k))
    println(m.len())
}
```

An iterator chain:

File `docs/wiki/snippets/broken/iterator_chain.rl` (does not work):

```rust
// Observed: compiles without an error and prints 0. The expected output is 3.
fn main() {
    let v = vec![1, 2, 3]
    let w = v.iter().map(|x| x * 2).collect()
    println(w.len())
}
```

### Traits, generics and closures

Calling a trait method through a generic bound:

File `docs/wiki/snippets/broken/generic_bound_call.rl` (does not work):

```rust
// Observed: prints 0 and 0. The expected output is 13 and 21.
trait Speak {
    fn say(&self) -> i32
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
}

fn show<T: Speak>(t: T) -> i32 {
    t.say()
}

fn main() {
    println(show(Dog { age: 4 }))
    println(show(Cat { age: 1 }))
}
```

Calling a method through a `dyn` function parameter:

File `docs/wiki/snippets/broken/dyn_parameter.rl` (does not work):

```rust
// Observed: prints 13, 21, then 0. Calling through a dyn parameter returns 0; the expected last line is 13.
trait Speak {
    fn say(&self) -> i32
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
}

fn go(s: &dyn Speak) -> i32 {
    s.say()
}

fn main() {
    let a: &dyn Speak = Dog { age: 4 }
    let b: &dyn Speak = Cat { age: 1 }
    println(a.say())
    println(b.say())
    println(go(a))
}
```

Passing a closure to a function:

File `docs/wiki/snippets/broken/closure_argument.rl` (does not work):

```rust
// Observed: prints 15, then 0. Calling the closure directly works; passing it to a function gives 0 (expected 11).
fn apply(f: fn(i32) -> i32, v: i32) -> i32 {
    f(v)
}

fn main() {
    let k = 10
    let add = |x: i32| x + k
    println(add(5))
    println(apply(add, 1))
}
```

## What this means for your programs

- Keep to the features on the earlier pages. They were each run and compared with the right answer.
- Test every program against an answer you worked out by hand. The shipped programs in `examples/` are the ones the project checked this way.
- Run the compiler under a memory limit (see [Getting started](Getting-Started.md)).
- The measured counts are in [KNOWN_ISSUES.md](https://github.com/SaraswatiSystems/mylang/blob/main/KNOWN_ISSUES.md).
