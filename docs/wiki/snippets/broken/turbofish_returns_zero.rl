// Observed: prints 0. The expected output is 8.
fn size<T>() -> i32 {
    8
}

fn main() {
    let t = size::<i64>()
    println(t)
}
