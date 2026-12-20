// Observed: the program prints 3000000 but its memory use grows with every turn of the loop,
// about 375 MB for 3000000 turns (37 MB for 300000). Nothing the loop builds is ever freed.
fn main() {
    let mut i = 0
    while i < 3000000 {
        let s = format("item number {} of the list", i)
        if s.len() == 0 {
            println("empty")
        }
        i = i + 1
    }
    println(i)
}
