fn main() {
    let mut m: HashMap<String, i32> = HashMap::new()
    let a = "apple"
    let b = "banana"
    m.insert(a, 5)
    m.insert(b, 7)
    println(m.get(a) + m.get(b))
    m.insert(a, 6)
    println(m.get(a))
    println(m.len())
    let c = "cherry"
    if m.contains_key(c) {
        println("has cherry")
    } else {
        println("no cherry")
    }
}
