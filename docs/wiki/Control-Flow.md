# Control flow

[Home](index.md) · Next: [Functions](Functions.md)

## if and else

`if` is an expression: it produces a value, and the last expression of each branch is that value. There are no parentheses around the condition.

File `docs/wiki/snippets/control-flow_01.rl`:

```rust
fn sign(n: i32) -> i32 {
    if n > 0 {
        1
    } else if n < 0 {
        -1
    } else {
        0
    }
}

fn main() {
    println(sign(12))
    println(sign(-4))
    println(sign(0))
    let x = 7
    let kind = if x % 2 == 0 { 100 } else { 200 }
    println(kind)
}
```

Output:

```
1
-1
0
200
```

## while, loop, break and continue

`while` repeats as long as its condition holds. `loop` repeats until `break`. `continue` goes to the next turn.

File `docs/wiki/snippets/control-flow_02.rl`:

```rust
fn main() {
    let mut i = 0
    while i < 3 {
        println(i)
        i = i + 1
    }
    let mut n = 0
    loop {
        n = n + 1
        if n == 4 {
            break
        }
    }
    println(n)
    let mut j = 0
    while j < 6 {
        j = j + 1
        if j % 2 == 0 {
            continue
        }
        println(j)
    }
}
```

Output:

```
0
1
2
4
1
3
5
```

## for

`for` goes over a range (`0..3` is 0, 1, 2; `1..=3` is 1, 2, 3) or over a `Vec`.

File `docs/wiki/snippets/control-flow_03.rl`:

```rust
fn main() {
    for k in 0..3 {
        println(k)
    }
    for q in 1..=3 {
        println(q * 10)
    }
    let mut total = 0
    for v in vec![4, 5, 6] {
        total = total + v
    }
    println(total)
}
```

Output:

```
0
1
2
10
20
30
15
```

Other things you may expect to loop over (for example `v.iter()` with adapters such as `map`) do not work in this release. See [limits](Limits.md).

## match

`match` compares a value with patterns, top to bottom, and runs the first arm that fits. Arms are written `pattern -> result`, separated by commas or newlines. `_` matches anything. `name if condition` is a guard. `match` is an expression too.

File `docs/wiki/snippets/control-flow_04.rl`:

```rust
fn describe(n: i32) -> i32 {
    match n {
        0 -> 100,
        1 -> 101,
        k if k > 10 -> 200,
        _ -> 300,
    }
}

fn main() {
    println(describe(0))
    println(describe(1))
    println(describe(15))
    println(describe(5))
    let x = 5
    let s = match x {
        1 -> 10,
        5 -> 50,
        _ -> 0,
    }
    println(s)
}
```

Output:

```
100
101
200
300
50
```

`match` on enums is on the [enums page](Enums-and-Match.md).

Next: [Functions](Functions.md).
