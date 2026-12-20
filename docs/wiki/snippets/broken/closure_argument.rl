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
