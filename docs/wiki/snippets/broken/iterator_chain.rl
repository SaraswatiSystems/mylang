// Observed: compiles without an error and prints 0. The expected output is 3.
fn main() {
    let v = vec![1, 2, 3]
    let w = v.iter().map(|x| x * 2).collect()
    println(w.len())
}
