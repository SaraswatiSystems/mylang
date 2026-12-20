struct Wrap<T> {
    v: T,
}

impl<T> Wrap<T> {
    fn new(x: T) -> Wrap<T> {
        Wrap { v: x }
    }

    fn get(&self) -> T {
        self.v
    }
}

struct Pair<A, B> {
    a: A,
    b: B,
}

impl<A, B> Pair<A, B> {
    fn first(&self) -> A {
        self.a
    }
}

fn main() {
    let w = Wrap { v: 42 }
    println(w.get())
    println(Wrap::new(5).v)
    let p = Pair { a: 1, b: 2 }
    println(p.first())
    println(p.b)
}
