fn main() {
    let mut m = HashMap::new()
    m.insert(1, 10)
    println(m.get(1))
    println(m.len())
    if m.contains_key(1) {
        println("contains_key")
    }
    m.remove(1)
    println(m.len())
    let a: Option<i32> = Some(7)
    println(a.unwrap())
    if a.is_some() {
        println("is_some")
    }
    let b: Option<i32> = None
    if b.is_none() {
        println("is_none")
    }
    let r: Result<i32, String> = Ok(5)
    if let Ok(x) = r {
        println(x)
    }
    println(3.9 as i32)
    println(7 as f64 / 2.0)
}
