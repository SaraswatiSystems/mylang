// Observed: prints a large number (an address). Option and Result values cannot be printed; take them apart with match or if let.
fn main() {
    let o: Option<i32> = Some(7)
    println(o)
}
