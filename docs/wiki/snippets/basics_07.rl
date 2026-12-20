fn half(x: f64) -> f64 {
    x / 2.0
}

fn main() {
    let a = 1.5
    println(a + 0.25)
    println(a * a)
    println(a - 4.0)
    println(10.0 / 4.0)
    println(1.0 / 3.0)
    println(half(9.0))
    println(7 as f64 / 2.0)
    println(3.9 as i32)
    if a > 1.0 {
        println("greater")
    }
}
