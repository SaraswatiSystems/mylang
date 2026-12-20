# Basics

[Home](index.md) · Next: [Control Flow](Control-Flow.md)

## Variables

`let` makes a variable. `let mut` makes one you can change. A second `let` with the same name hides the first one.

File `docs/wiki/snippets/basics_01.rl`:

```rust
fn main() {
    let a = 5
    let mut b = 10
    b = b + a
    println(a)
    println(b)
    let b = b * 2
    println(b)
}
```

Output:

```
5
15
30
```

Types are inferred from the value. You can write them (`let n: i64 = 5`) but the compiler does not check them: see [limits](Limits.md).

## Integers

The integer types `i32`, `i64`, `u8` and `u64` were tested. Division of integers truncates toward zero, and `%` takes the sign of the left operand, as in Rust. The bit operators are `<<`, `&`, `|`, `^` and `~` (bitwise NOT; `!` is logical NOT).

File `docs/wiki/snippets/basics_02.rl`:

```rust
fn main() {
    println(17 / 5)
    println(17 % 5)
    println(-7 / 2)
    println(-7 % 3)
    println(10 - 3 * 2)
    println((10 - 3) * 2)
    println(1 << 4)
    println(0xFF & 0x0F)
    println(5 | 2)
    println(5 ^ 1)
    println(~0)
}
```

Output:

```
3
2
-3
-1
4
14
16
15
7
4
-1
```

Large values work when you annotate the type:

File `docs/wiki/snippets/basics_04.rl`:

```rust
fn main() {
    let big: i64 = 3000000000
    println(big * 2)
    let huge: u64 = 10000000000
    println(huge / 3)
    let small: u8 = 255
    println(small)
    println(7 as i64 * 1000000000000)
}
```

Output:

```
6000000000
3333333333
255
7000000000000
```

**Limit:** an `i32` is not 32 bits wide. `2147483647 + 1` prints `2147483648` instead of overflowing. Do not rely on wrap-around or on overflow errors.

## Booleans

File `docs/wiki/snippets/basics_03.rl`:

```rust
fn main() {
    let yes = true
    let no = false
    println(yes)
    println(!yes)
    println(yes && no)
    println(yes || no)
    println(3 < 4)
    println(3 == 4)
    println(3 != 4)
    println(!no && 2 >= 2)
}
```

Output:

```
true
false
false
true
true
false
true
true
```

`&&` and `||` combine booleans, `!` negates. **Limit:** printing the result of a string method such as `s.contains(...)` directly prints `1` instead of `true`. Use it as an `if` condition instead (see below).

## Strings

String literals are written in double quotes. `s.len()` is the length, `s.char_at(i)` is the character at position `i`, and `s.substring(from, to)` takes characters from `from` up to but not including `to`. `contains`, `starts_with` and `ends_with` work when used as an `if` condition.

File `docs/wiki/snippets/basics_05.rl`:

```rust
fn main() {
    let s = "hello world"
    println(s)
    println(s.len())
    println(s.substring(0, 5))
    println(s.char_at(4))
    if s.contains("wor") {
        println("contains wor")
    }
    if s.starts_with("hello") {
        println("starts with hello")
    }
    if s.ends_with("hello") {
        println("ends with hello")
    } else {
        println("does not end with hello")
    }
    if s == "hello world" {
        println("equal")
    }
}
```

Output:

```
hello world
11
hello
o
contains wor
starts with hello
does not end with hello
equal
```

There is no `+` for strings: it compiles and the program crashes. Build strings with `format` or with `push_str` on a `String`, as the next program shows. More string work is on the [collections](Collections.md) page, and the failing cases are in [limits](Limits.md).

## Formatting and printing

`format("... {} ...", a, b)` returns a string. `{}` takes the next argument. `{:>5}` right-aligns in a field of 5 characters and `{:<5}` left-aligns. `x.to_string()` turns an integer into a string. `String::new()` makes an empty string you can add to with `push_str`.

File `docs/wiki/snippets/basics_06.rl`:

```rust
fn main() {
    let name = "Ann"
    let age = 31
    println(format("Hello, {}!", name))
    println(format("{} is {} years old", name, age))
    println(format("[{:>5}]", age))
    println(format("[{:<5}]", age))
    let text = age.to_string()
    println(text.len())
    let mut line = String::new()
    line.push_str("ab")
    line.push_str("cd")
    println(line)
}
```

Output:

```
Hello, Ann!
Ann is 31 years old
[   31]
[31   ]
2
abcd
```

## Floating point

`f64` works for simple arithmetic when the values are held in variables, passed to functions and compared. `as` converts between integers and floats.

File `docs/wiki/snippets/basics_07.rl`:

```rust
fn half(x: f64) -> f64 {
    x / 2.0
}

fn main() {
    let a = 1.5
    println(a + 0.25)
    println(a * a)
    println(a - 4.0)
    println(10.0 / 4.0)
    println(1.0 / 3.0)
    println(half(9.0))
    println(7 as f64 / 2.0)
    println(3.9 as i32)
    if a > 1.0 {
        println("greater")
    }
}
```

Output:

```
1.75
2.25
-2.5
2.5
0.3333333333333333
4.5
3.5
3
greater
```

**Limits:** some `f64` values print as a large integer instead of as a decimal number: for example `0.1 + 0.2`, the result of `.sqrt()`, and any `f64` held inside an enum, `Option` or `Result`. If a float program prints a huge integer, this is the cause. Do not trust float output without checking it by hand. See [limits](Limits.md).

## Constants, arrays and tuples

`const NAME: type = value` defines a constant. `[a, b, c]` is an array that you index with `[i]` and measure with `.len()`. A tuple is written `(a, b)`; read it with `.0` and `.1` or take it apart with `let (a, b) = ...`.

File `docs/wiki/snippets/basics_08.rl`:

```rust
const LIMIT: i32 = 100

fn pair() -> (i32, i32) {
    (3, 4)
}

fn main() {
    println(LIMIT * 2)
    let arr = [10, 20, 30]
    println(arr[1])
    println(arr.len())
    let t = pair()
    println(t.0)
    println(t.1)
    let (a, b) = pair()
    println(a + b)
}
```

Output:

```
200
20
3
3
4
7
```

Next: [Control flow](Control-Flow.md).
