fn main() {
    let n: i64 = 80000;
    let mut x: i64 = 12345;
    let mut v: Vec<i64> = Vec::new();
    for _ in 0..n {
        x = (x * 1103515245 + 12345) % 2147483648;
        v.push(x % 1000);
    }
    for a in 1..n as usize {
        let key = v[a];
        let mut b = a as i64 - 1;
        while b >= 0 && v[b as usize] > key {
            v[(b + 1) as usize] = v[b as usize];
            b -= 1;
        }
        v[(b + 1) as usize] = key;
    }
    let mut check: i64 = 0;
    for c in 0..n as usize {
        check += v[c] * (c as i64 % 10 + 1);
    }
    println!("{}\n{}\n{}", check, v[0], v[n as usize - 1]);
}
