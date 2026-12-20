fn main() {
    let n: i64 = 30000000;
    let mut composite: Vec<i64> = vec![0; (n + 1) as usize];
    let mut count: i64 = 0;
    let mut i: i64 = 2;
    while i <= n {
        if composite[i as usize] == 0 {
            count += 1;
            let mut j = i * i;
            while j <= n {
                composite[j as usize] = 1;
                j += i;
            }
        }
        i += 1;
    }
    println!("{}", count);
}
