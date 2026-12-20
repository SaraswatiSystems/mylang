struct Counter {
    n: i32,
}

impl Counter {
    fn inc(&mut self) {
        self.n = self.n + 1
    }

    fn add(&mut self, k: i32) {
        self.n = self.n + k
    }
}

fn main() {
    let mut c = Counter { n: 0 }
    c.inc()
    c.inc()
    c.add(10)
    println(c.n)
    c.n = 100
    println(c.n)
}
