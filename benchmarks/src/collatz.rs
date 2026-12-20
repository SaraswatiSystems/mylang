fn main() {
    let limit: i64 = 4000000;
    let mut total: i64 = 0;
    let mut best: i64 = 0;
    let mut best_n: i64 = 0;
    for n in 1..limit {
        let mut m = n;
        let mut steps: i64 = 0;
        while m != 1 {
            if m % 2 == 0 { m = m / 2; } else { m = 3 * m + 1; }
            steps += 1;
        }
        total += steps;
        if steps > best { best = steps; best_n = n; }
    }
    println!("{}\n{}\n{}", total, best_n, best);
}
