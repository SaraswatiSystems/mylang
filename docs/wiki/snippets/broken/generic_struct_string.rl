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
