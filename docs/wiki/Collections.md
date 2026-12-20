# Collections

[Home](index.md) · Next: [Built-in Functions](Built-in-Functions.md)

## Vec

`Vec<T>` is a growable list. `Vec::new()` makes an empty one, `vec![a, b, c]` makes one with values. Positions start at 0. `get(i)` and `v[i]` read, `set(i, x)` and `v[i] = x` write. `push` adds at the end, `pop` removes and returns the last value, `insert(i, x)` and `remove(i)` work at a position, `clear()` empties it and `clone()` copies it.

File `docs/wiki/snippets/collections_01.rl`:

```rust
fn main() {
    let mut v: Vec<i32> = Vec::new()
    v.push(10)
    v.push(20)
    v.push(30)
    println(v.len())
    println(v.get(1))
    v.set(1, 99)
    println(v.get(1))
    let last = v.pop()
    println(last)
    println(v.len())
    if v.is_empty() {
        println("empty")
    } else {
        println("not empty")
    }
}
```

Output:

```
3
20
99
30
2
not empty
```

`is_empty()` is used as an `if` condition. Check `len()` or `is_empty()` before you `get` or `pop`. A position past the end is not reported as an error; in a test `get(10)` on a 3-element vector returned 0.

File `docs/wiki/snippets/collections_02.rl`:

```rust
fn main() {
    let mut v = vec![1, 3, 5]
    v.insert(1, 2)
    println(v.get(0))
    println(v.get(1))
    println(v.get(2))
    println(v.len())
    let removed = v.remove(0)
    println(removed)
    println(v.get(0))
    println(v.len())
    let mut w = v.clone()
    w.push(100)
    println(v.len())
    println(w.len())
    println(w[3])
    w[0] = 9
    println(w[0])
    v.clear()
    println(v.len())
}
```

Output:

```
1
2
3
4
1
2
3
3
4
100
9
0
```

**Limits:** `v.contains(x)` gives the wrong answer, and `sort`, `reverse`, `swap`, `first`, `last` and `iter` do nothing useful: a call to a method the compiler does not have compiles and returns 0 (see [limits](Limits.md)). Write a `while` loop when you need one of them.

## Vec of Vec

File `docs/wiki/snippets/collections_03.rl`:

```rust
fn main() {
    let mut grid: Vec<Vec<i32>> = Vec::new()
    let mut r = 0
    while r < 2 {
        let mut row: Vec<i32> = Vec::new()
        let mut c = 0
        while c < 3 {
            row.push(r * 10 + c)
            c = c + 1
        }
        grid.push(row)
        r = r + 1
    }
    println(grid.len())
    println(grid.get(1).get(2))
    println(grid[0][1])
}
```

Output:

```
2
12
1
```

## HashMap

`HashMap::new()` makes an empty map. `insert(k, v)` adds or replaces, `get(k)` returns the value (0 for a key that is missing), `contains_key(k)` is an `if` condition, `remove(k)` deletes and `len()` counts. Integer keys work as you would expect.

File `docs/wiki/snippets/collections_04.rl`:

```rust
fn main() {
    let mut m = HashMap::new()
    m.insert(1, 10)
    m.insert(2, 20)
    println(m.len())
    println(m.get(2))
    m.insert(2, 25)
    println(m.get(2))
    println(m.len())
    if m.contains_key(2) {
        println("has 2")
    }
    if m.contains_key(5) {
        println("has 5")
    } else {
        println("no 5")
    }
    m.remove(1)
    println(m.len())
}
```

Output:

```
2
20
25
2
has 2
no 5
1
```

String keys work when the key is a variable. Look up with the same kind of key you inserted.

File `docs/wiki/snippets/collections_05.rl`:

```rust
fn main() {
    let mut m: HashMap<String, i32> = HashMap::new()
    let a = "apple"
    let b = "banana"
    m.insert(a, 5)
    m.insert(b, 7)
    println(m.get(a) + m.get(b))
    m.insert(a, 6)
    println(m.get(a))
    println(m.len())
    let c = "cherry"
    if m.contains_key(c) {
        println("has cherry")
    } else {
        println("no cherry")
    }
}
```

Output:

```
12
6
2
no cherry
```

**Limit:** a string literal written directly in `insert("a", 1)` or `get("a")` does not find its key. Put the string in a variable first. Because `get` returns 0 for a missing key, you cannot tell "missing" from "stored 0" by `get` alone; use `contains_key`.

## Strings in collections

A `Vec<String>` needs `.to_string()` on each literal you push. `format` builds a string from pieces, which is the way to join strings.

File `docs/wiki/snippets/collections_06.rl`:

```rust
fn main() {
    let mut names: Vec<String> = Vec::new()
    names.push("x".to_string())
    names.push("yy".to_string())
    println(names.get(1))
    println(names.get(0))
    println(names.len())
    let a = "foo"
    let b = "bar"
    let c = format("{}{}", a, b)
    println(c)
    println(c.len())
    if c == "foobar" {
        println("equal")
    }
}
```

Output:

```
yy
x
2
foobar
6
equal
```

**Limits:** pushing a string literal without `.to_string()` gives a wrong result, and `s.push_str(piece)` inside a loop where `piece` came from `format` produced garbage in the test in [limits](Limits.md).

Next: [Built-in functions](Built-in-Functions.md).
