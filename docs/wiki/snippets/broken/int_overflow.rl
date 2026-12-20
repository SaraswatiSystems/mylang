// Observed: prints 2147483648. An i32 does not wrap or stop at 2147483647.
fn main() {
    let big = 2147483647
    println(big + 1)
}
