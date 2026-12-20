struct P {
    x: i32,
    y: i32,
}

fn P.sum(self) -> i32 {
    self.x + self.y
}

fn P.bump(&mut self) {
    self.x = self.x + 1
    self.y = self.y + 10
}

fn main() {
    let p = P { x: 1, y: 2 }
    println(p.sum())
    let mut q = P { x: 5, y: 6 }
    q.bump()
    println(q.x)
    println(q.y)
}
