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
