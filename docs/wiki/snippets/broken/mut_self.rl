// Observed: does not compile. The compiler prints "parse errors:" and exits with status 1.
struct B {
    n: i32,
}

impl B {
    fn add(mut self, k: i32) -> B {
        self.n = self.n + k
        self
    }
}

fn main() {
    let b = B { n: 1 }.add(2)
    println(b.n)
}
