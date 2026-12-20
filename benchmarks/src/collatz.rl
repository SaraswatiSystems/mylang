fn main() {
    let limit: i64 = 4000000
    let mut total: i64 = 0
    let mut best: i64 = 0
    let mut best_n: i64 = 0
    let mut n: i64 = 1
    while n < limit {
        let mut m: i64 = n
        let mut steps: i64 = 0
        while m != 1 {
            if m % 2 == 0 {
                m = m / 2
            } else {
                m = 3 * m + 1
            }
            steps = steps + 1
        }
        total = total + steps
        if steps > best {
            best = steps
            best_n = n
        }
        n = n + 1
    }
    println(total)
    println(best_n)
    println(best)
}
