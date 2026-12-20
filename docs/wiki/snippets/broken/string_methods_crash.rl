// Observed: compiles, then the program crashes with a segmentation fault (exit status 139).
fn main() {
    let s = "hello"
    println(s.to_uppercase())
}
