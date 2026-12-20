// Observed: prints an empty line (sometimes unreadable bytes) instead of yy.
fn main() {
    let mut v: Vec<String> = Vec::new()
    v.push("x")
    v.push("yy")
    println(v.get(1))
}
