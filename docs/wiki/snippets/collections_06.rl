fn main() {
    let mut names: Vec<String> = Vec::new()
    names.push("x".to_string())
    names.push("yy".to_string())
    println(names.get(1))
    println(names.get(0))
    println(names.len())
    let a = "foo"
    let b = "bar"
    let c = format("{}{}", a, b)
    println(c)
    println(c.len())
    if c == "foobar" {
        println("equal")
    }
}
