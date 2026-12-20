fn ident<T>(x: T) -> T {
    x
}

fn bigger<T: PartialOrd>(a: T, b: T) -> T {
    if a > b { a } else { b }
}

fn main() {
    println(ident(5))
    println(bigger(3, 9))
    println(bigger(9, 3))
}
