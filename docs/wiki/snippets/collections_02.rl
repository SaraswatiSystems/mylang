fn main() {
    let mut v = vec![1, 3, 5]
    v.insert(1, 2)
    println(v.get(0))
    println(v.get(1))
    println(v.get(2))
    println(v.len())
    let removed = v.remove(0)
    println(removed)
    println(v.get(0))
    println(v.len())
    let mut w = v.clone()
    w.push(100)
    println(v.len())
    println(w.len())
    println(w[3])
    w[0] = 9
    println(w[0])
    v.clear()
    println(v.len())
}
