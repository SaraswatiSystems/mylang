fn main() {
    let s = "hello world"
    println(s)
    println(s.len())
    println(s.substring(0, 5))
    println(s.char_at(4))
    if s.contains("wor") {
        println("contains wor")
    }
    if s.starts_with("hello") {
        println("starts with hello")
    }
    if s.ends_with("hello") {
        println("ends with hello")
    } else {
        println("does not end with hello")
    }
    if s == "hello world" {
        println("equal")
    }
}
