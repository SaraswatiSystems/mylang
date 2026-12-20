fn main() {
    let n: i64 = 40000
    let mut total: i64 = 0
    let mut i: i64 = 0
    while i < n {
        let mut j: i64 = 0
        while j < n {
            total = total + (i * j) % 7
            j = j + 1
        }
        i = i + 1
    }
    println(total)
}
