fn main() {
    for k in 0..3 {
        println(k)
    }
    for q in 1..=3 {
        println(q * 10)
    }
    let mut total = 0
    for v in vec![4, 5, 6] {
        total = total + v
    }
    println(total)
}
