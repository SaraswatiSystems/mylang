// Observed: compiles without an error. Prints 3, 0, 0: sort() does nothing and last() / abs() return 0.
fn main() {
    let mut v = vec![3, 1, 2]
    v.sort()
    println(v.get(0))
    println(v.last())
    let n = 0 - 5
    println(n.abs())
}
