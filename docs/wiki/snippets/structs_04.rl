struct P {
    x: i32,
    y: i32,
}

struct Outer {
    inner: P,
    k: i32,
}

fn main() {
    let mut ps: Vec<P> = Vec::new()
    ps.push(P { x: 1, y: 2 })
    ps.push(P { x: 3, y: 4 })
    let mut t = 0
    for p in ps {
        t = t + p.x * p.y
    }
    println(t)
    println(ps[0].y)
    let o = Outer { inner: P { x: 7, y: 8 }, k: 1 }
    println(o.inner.y)
    println(o.k)
}
