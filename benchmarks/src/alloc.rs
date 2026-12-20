fn main() {
    let rounds: i64 = 200;
    let per: i64 = 1000000;
    let mut total: i64 = 0;
    for r in 0..rounds {
        let mut v: Vec<i64> = Vec::new();
        for i in 0..per {
            v.push(i * 3 + r);
        }
        for k in 0..per as usize {
            total += v[k] % 1000;
        }
    }
    println!("{}", total);
}
