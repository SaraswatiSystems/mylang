fn main() {
    let mut m = HashMap::new()
    m.insert(1, 10)
    m.insert(2, 20)
    println(m.len())
    println(m.get(2))
    m.insert(2, 25)
    println(m.get(2))
    println(m.len())
    if m.contains_key(2) {
        println("has 2")
    }
    if m.contains_key(5) {
        println("has 5")
    } else {
        println("no 5")
    }
    m.remove(1)
    println(m.len())
}
