struct Rect {
    w: i32,
    h: i32,
}

impl Rect {
    fn area(&self) -> i32 {
        self.w * self.h
    }

    fn square(side: i32) -> Rect {
        Rect { w: side, h: side }
    }

    fn scale(&self, k: i32) -> Rect {
        Rect { w: self.w * k, h: self.h * k }
    }
}

fn main() {
    let r = Rect { w: 3, h: 4 }
    println(r.area())
    println(r.w)
    let s = Rect::square(5)
    println(s.area())
    println(r.scale(2).area())
}
