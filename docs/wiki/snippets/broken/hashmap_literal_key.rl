// Observed: prints 0, 0, 2. The keys were inserted as string literals, so get() finds nothing (expected 1, 2, 2).
fn main() {
    let mut m: HashMap<String, i32> = HashMap::new()
    m.insert("a", 1)
    m.insert("b", 2)
    let k = "b"
    println(m.get("a"))
    println(m.get(k))
    println(m.len())
}
