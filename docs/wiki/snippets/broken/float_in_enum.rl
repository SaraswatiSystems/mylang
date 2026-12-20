// Observed: prints 4612811918334230528 instead of 2.5 (the raw bits of the f64 as an integer).
enum Holder {
    Num(f64),
    Nothing,
}

fn main() {
    let o = Holder::Num(2.5)
    match o {
        Holder::Num(f) -> println(f),
        Holder::Nothing -> println("none"),
    }
}
