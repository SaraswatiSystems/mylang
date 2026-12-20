fn main() {
    let rounds: i64 = 200
    let per: i64 = 1000000
    let mut total: i64 = 0
    let mut r: i64 = 0
    while r < rounds {
        let mut v: Vec<i64> = Vec::new()
        let mut i: i64 = 0
        while i < per {
            v.push(i * 3 + r)
            i = i + 1
        }
        let mut k: i64 = 0
        while k < per {
            total = total + v[k] % 1000
            k = k + 1
        }
        r = r + 1
    }
    println(total)
}
