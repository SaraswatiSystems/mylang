// Observed: compiles without any error. Prints "ran", then "true" for the bool that was set to 5.
fn main() {
    let x: i32 = "hello"
    println("ran")
    let y: bool = 5
    println(y)
}
