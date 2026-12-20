// Observed: prints an empty line and then 3. The expected output is bob, then 3.
struct S {
    name: String,
    n: i32,
}

fn main() {
    let a = S { name: "bob", n: 3 }
    println(a.name)
    println(a.n)
}
