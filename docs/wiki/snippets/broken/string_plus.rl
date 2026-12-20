// Observed: compiles, then the program crashes with a segmentation fault (exit status 139).
fn main() {
    let a = "foo".to_string()
    let b = "bar".to_string()
    let c = a + b
    println(c)
}
