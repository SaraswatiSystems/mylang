fn describe(n: i32) -> i32 {
    match n {
        0 -> 100,
        1 -> 101,
        k if k > 10 -> 200,
        _ -> 300,
    }
}

fn main() {
    println(describe(0))
    println(describe(1))
    println(describe(15))
    println(describe(5))
    let x = 5
    let s = match x {
        1 -> 10,
        5 -> 50,
        _ -> 0,
    }
    println(s)
}
