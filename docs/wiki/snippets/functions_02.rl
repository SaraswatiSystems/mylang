fn fact(n: i32) -> i32 {
    if n <= 1 {
        return 1
    }
    n * fact(n - 1)
}

fn gcd(a: i32, b: i32) -> i32 {
    if b == 0 {
        a
    } else {
        gcd(b, a % b)
    }
}

fn min_max(a: i32, b: i32) -> (i32, i32) {
    if a < b { (a, b) } else { (b, a) }
}

fn main() {
    println(fact(5))
    println(fact(10))
    println(gcd(48, 18))
    let (lo, hi) = min_max(9, 4)
    println(lo)
    println(hi)
}
