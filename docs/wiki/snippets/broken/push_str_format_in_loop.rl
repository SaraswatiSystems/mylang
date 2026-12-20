// Observed: prints garbage bytes and then a length of 8. The expected output is "0,1,2," and a length of 6.
fn main() {
    let mut s = String::new()
    let mut i = 0
    while i < 3 {
        let piece = format("{},", i)
        s.push_str(piece)
        i = i + 1
    }
    println(s)
    println(s.len())
}
