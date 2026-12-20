fn find(n: i32) -> Option<i32> {
    if n > 2 {
        Some(n * 10)
    } else {
        None
    }
}

fn main() {
    let a: Option<i32> = Some(7)
    println(a.unwrap())
    if let Some(x) = a {
        println(x)
    } else {
        println(-1)
    }
    let b = find(1)
    if let Some(y) = b {
        println(y)
    } else {
        println(-1)
    }
    match find(3) {
        Some(v) -> println(v + 1),
        None -> println(0),
    }
    if b.is_none() {
        println("b is none")
    }
}
