fn main() {
    let s = "hello"
    println(s.len())
    println(s.substring(1, 3))
    println(s.char_at(0))
    if s.contains("ell") {
        println("contains")
    }
    if s.starts_with("he") {
        println("starts_with")
    }
    if s.ends_with("lo") {
        println("ends_with")
    }
    let e = ""
    if e.is_empty() {
        println("is_empty")
    }
    if s == "hello" {
        println("==")
    }
}
