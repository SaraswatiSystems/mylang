enum Shape {
    Circle(i32),
    Rect(i32, i32),
    Empty,
}

enum Color {
    Red,
    Green,
    Blue,
}

fn area(s: Shape) -> i32 {
    match s {
        Shape::Circle(r) -> r * r * 3,
        Shape::Rect(w, h) -> w * h,
        Shape::Empty -> 0,
    }
}

fn code(c: Color) -> i32 {
    match c {
        Color::Red -> 1,
        Color::Green -> 2,
        Color::Blue -> 3,
    }
}

fn main() {
    println(area(Shape::Circle(2)))
    println(area(Shape::Rect(3, 4)))
    println(area(Shape::Empty))
    println(code(Color::Green))
}
