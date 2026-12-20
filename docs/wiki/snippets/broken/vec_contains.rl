// Observed: prints "no 2". The vector holds 2, so the expected output is "has 2".
fn main() {
    let v = vec![1, 2, 3]
    if v.contains(2) {
        println("has 2")
    } else {
        println("no 2")
    }
}
