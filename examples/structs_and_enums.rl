// structs_and_enums.rl — Structs, methods, enums, and pattern matching

struct Point {
    x: i32,
    y: i32,
}

fn Point.distance_squared(self) -> i32 {
    self.x * self.x + self.y * self.y
}

fn Point.translate(self, dx: i32, dy: i32) -> Point {
    Point { x: self.x + dx, y: self.y + dy }
}

enum Shape {
    Circle(i32),
    Rectangle(i32, i32),
}

fn area(shape: Shape) -> i32 {
    match shape {
        Shape::Circle(r) -> r * r * 3,
        Shape::Rectangle(w, h) -> w * h,
    }
}

enum Color {
    Red,
    Green,
    Blue,
}

fn color_name(c: Color) -> i32 {
    match c {
        Color::Red -> 1,
        Color::Green -> 2,
        Color::Blue -> 3,
    }
}

fn main() {
    let p = Point { x: 3, y: 4 }
    println(p.distance_squared())

    let p2 = p.translate(10, 20)
    println(p2.x)
    println(p2.y)

    let circ = Shape::Circle(5)
    println(area(circ))

    let rect = Shape::Rectangle(4, 6)
    println(area(rect))

    let c = Color::Red
    println(color_name(c))
}
