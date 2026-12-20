// Observed: prints 4612811918334230528 instead of 2.5.
fn main() {
    let o: Option<f64> = Some(2.5)
    if let Some(v) = o {
        println(v)
    }
}
