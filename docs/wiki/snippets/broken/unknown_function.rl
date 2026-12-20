// Observed: compiles without an error. Every line prints 0: the functions do not exist and the call silently returns 0.
fn main() {
    println(missing(3))
    println(min(3, 4))
    println(max(3, 4))
    println(abs(-5))
    println(parse_int("123"))
    println(sqrt(16.0))
}
