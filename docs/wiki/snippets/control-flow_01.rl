fn sign(n: i32) -> i32 {
    if n > 0 {
        1
    } else if n < 0 {
        -1
    } else {
        0
    }
}

fn main() {
    println(sign(12))
    println(sign(-4))
    println(sign(0))
    let x = 7
    let kind = if x % 2 == 0 { 100 } else { 200 }
    println(kind)
}
