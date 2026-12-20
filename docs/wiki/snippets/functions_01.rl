fn add(a: i32, b: i32) -> i32 {
    a + b
}

fn is_even(n: i32) -> bool {
    n % 2 == 0
}

fn greet() {
    println("hi")
}

fn square(x: i32) -> i32 = x * x

fn clamp_low(n: i32) -> i32 {
    if n < 0 {
        return 0
    }
    n
}

fn main() {
    println(add(2, 3))
    println(is_even(10))
    println(is_even(7))
    greet()
    println(square(7))
    println(clamp_low(-5))
    println(clamp_low(8))
}
