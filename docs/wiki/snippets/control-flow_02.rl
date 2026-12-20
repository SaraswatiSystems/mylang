fn main() {
    let mut i = 0
    while i < 3 {
        println(i)
        i = i + 1
    }
    let mut n = 0
    loop {
        n = n + 1
        if n == 4 {
            break
        }
    }
    println(n)
    let mut j = 0
    while j < 6 {
        j = j + 1
        if j % 2 == 0 {
            continue
        }
        println(j)
    }
}
