fn main() {
    let n: i64 = 40000;
    let mut total: i64 = 0;
    for i in 0..n {
        for j in 0..n {
            total += (i * j) % 7;
        }
    }
    println!("{}", total);
}
