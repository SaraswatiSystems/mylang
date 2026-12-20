enum Cmd {
    Add(i32, i32),
    Neg(i32),
}

fn run(c: Cmd) -> i32 {
    match c {
        Cmd::Add(a, b) -> a + b,
        Cmd::Neg(a) -> 0 - a,
    }
}

fn main() {
    let c = Cmd::Add(2, 3)
    println(run(c))
    println(run(Cmd::Neg(4)))
}
