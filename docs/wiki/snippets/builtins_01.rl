fn main() {
    let n = 42
    println(n)
    print("a")
    println("b")
    println(format("{}-{}", 1, 2))
    println(format("[{:>4}]", n))
    println(format("[{:<4}]", n))
    println(n.to_string())
    let s = "hey".to_string()
    println(s.len())
    println(s.as_str())
    let mut t = String::new()
    t.push_str("x")
    t.push_str("yz")
    println(t)
}
