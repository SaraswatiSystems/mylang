fn div(a: i32, b: i32) -> Result<i32, String> {
    if b == 0 {
        return Err("div by zero")
    }
    Ok(a / b)
}

fn chain(a: i32, b: i32) -> Result<i32, String> {
    let q = div(a, b)?
    Ok(q + 1)
}

fn main() {
    match div(10, 2) {
        Ok(v) -> println(v),
        Err(e) -> println(e),
    }
    match div(1, 0) {
        Ok(v) -> println(v),
        Err(e) -> println(e),
    }
    match chain(10, 2) {
        Ok(v) -> println(v),
        Err(e) -> println(e),
    }
    match chain(1, 0) {
        Ok(v) -> println(v),
        Err(e) -> println(e),
    }
}
