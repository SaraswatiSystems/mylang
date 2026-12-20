// Observed: prints 1 instead of true. Using the same call as an if condition is right.
fn main() {
    let s = "hello"
    println(s.contains("ell"))
}
