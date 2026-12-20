fn main() {
    let mut v: Vec<i32> = Vec::new()
    v.push(10)
    v.push(20)
    v.push(30)
    println(v.len())
    println(v.get(1))
    v.set(1, 99)
    println(v.get(1))
    let last = v.pop()
    println(last)
    println(v.len())
    if v.is_empty() {
        println("empty")
    } else {
        println("not empty")
    }
}
