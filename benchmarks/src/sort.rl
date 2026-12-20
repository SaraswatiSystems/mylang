fn main() {
    let n: i64 = 80000
    let mut v: Vec<i64> = Vec::new()
    let mut x: i64 = 12345
    let mut i: i64 = 0
    while i < n {
        x = (x * 1103515245 + 12345) % 2147483648
        v.push(x % 1000)
        i = i + 1
    }
    let mut a: i64 = 1
    while a < n {
        let key = v[a]
        let mut b: i64 = a - 1
        while b >= 0 && v[b] > key {
            v[b + 1] = v[b]
            b = b - 1
        }
        v[b + 1] = key
        a = a + 1
    }
    let mut check: i64 = 0
    let mut c: i64 = 0
    while c < n {
        check = check + v[c] * (c % 10 + 1)
        c = c + 1
    }
    println(check)
    println(v[0])
    println(v[n - 1])
}
