fn main() {
    let n: i64 = 30000000
    let mut composite: Vec<i64> = Vec::new()
    let mut k: i64 = 0
    while k <= n {
        composite.push(0)
        k = k + 1
    }
    let mut count: i64 = 0
    let mut i: i64 = 2
    while i <= n {
        if composite[i] == 0 {
            count = count + 1
            let mut j: i64 = i * i
            while j <= n {
                composite[j] = 1
                j = j + i
            }
        }
        i = i + 1
    }
    println(count)
}
