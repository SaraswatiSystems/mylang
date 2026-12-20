# Functions

[Home](index.md) · Next: [Structs](Structs.md)

A function is declared with `fn`, typed parameters and an optional return type after `->`. The last expression of the body is the return value; `return` leaves early. A function with no `->` returns nothing. A function that is just one expression can be written with `=`.

File `docs/wiki/snippets/functions_01.rl`:

```rust
fn add(a: i32, b: i32) -> i32 {
    a + b
}

fn is_even(n: i32) -> bool {
    n % 2 == 0
}

fn greet() {
    println("hi")
}

fn square(x: i32) -> i32 = x * x

fn clamp_low(n: i32) -> i32 {
    if n < 0 {
        return 0
    }
    n
}

fn main() {
    println(add(2, 3))
    println(is_even(10))
    println(is_even(7))
    greet()
    println(square(7))
    println(clamp_low(-5))
    println(clamp_low(8))
}
```

Output:

```
5
true
false
hi
49
0
8
```

## Recursion and several results

A function can call itself. To return several values, return a tuple and take it apart with `let (a, b) = ...`.

File `docs/wiki/snippets/functions_02.rl`:

```rust
fn fact(n: i32) -> i32 {
    if n <= 1 {
        return 1
    }
    n * fact(n - 1)
}

fn gcd(a: i32, b: i32) -> i32 {
    if b == 0 {
        a
    } else {
        gcd(b, a % b)
    }
}

fn min_max(a: i32, b: i32) -> (i32, i32) {
    if a < b { (a, b) } else { (b, a) }
}

fn main() {
    println(fact(5))
    println(fact(10))
    println(gcd(48, 18))
    let (lo, hi) = min_max(9, 4)
    println(lo)
    println(hi)
}
```

Output:

```
120
3628800
6
4
9
```

## Closures

A closure is written `|params| expression`. It can use variables from the place where it is written. You can call a closure that is held in a local variable.

File `docs/wiki/snippets/functions_03.rl`:

```rust
fn main() {
    let k = 10
    let add_k = |x: i32| x + k
    let mul = |a: i32, b: i32| a * b
    println(add_k(5))
    println(mul(3, 4))
}
```

Output:

```
15
12
```

**Limit:** passing a closure to another function as an argument compiles but the call returns 0. There is a failing example in [limits](Limits.md).

## Calling a function that does not exist

The compiler does not check that a function exists. A call to an unknown function compiles and returns 0, with no message. If an answer is 0 and you did not expect it, check the spelling and the [list of built-in functions](Built-in-Functions.md).

Next: [Structs](Structs.md).
