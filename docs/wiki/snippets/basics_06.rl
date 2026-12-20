fn main() {
    let name = "Ann"
    let age = 31
    println(format("Hello, {}!", name))
    println(format("{} is {} years old", name, age))
    println(format("[{:>5}]", age))
    println(format("[{:<5}]", age))
    let text = age.to_string()
    println(text.len())
    let mut line = String::new()
    line.push_str("ab")
    line.push_str("cd")
    println(line)
}
