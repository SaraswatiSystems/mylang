const LIMIT: i32 = 100

fn pair() -> (i32, i32) {
    (3, 4)
}

fn main() {
    println(LIMIT * 2)
    let arr = [10, 20, 30]
    println(arr[1])
    println(arr.len())
    let t = pair()
    println(t.0)
    println(t.1)
    let (a, b) = pair()
    println(a + b)
}
