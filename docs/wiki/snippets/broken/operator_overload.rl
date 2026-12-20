// Observed: compiles, then the program crashes with a segmentation fault (exit status 139).
struct A {
    v: i32,
}

impl Add for A {
    fn add(self, o: A) -> A {
        A { v: self.v + o.v }
    }
}

fn main() {
    let a = A { v: 3 }
    let b = A { v: 4 }
    println((a + b).v)
}
