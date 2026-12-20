fn main() {
    let mut v: Vec<i32> = Vec::new()
    v.push(3)
    v.push(4)
    println(v.get(0))
    v.set(0, 7)
    println(v[0])
    v.insert(1, 5)
    println(v.len())
    println(v.pop())
    println(v.remove(0))
    let w = vec![1, 2, 3]
    let c = w.clone()
    println(c.len())
    if !w.is_empty() {
        println("not empty")
    }
    v.clear()
    println(v.len())
}
