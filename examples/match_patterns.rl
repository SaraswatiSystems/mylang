// Pattern matching and exhaustiveness

enum Color {
    Red
    Green
    Blue
    Custom(u8, u8, u8)
}

fn color_name(c: Color) -> &str {
    match c {
        Color::Red -> "red"
        Color::Green -> "green"
        Color::Blue -> "blue"
        Color::Custom(r, g, b) -> "custom"
    }
}

fn classify_number(n: i32) -> &str {
    match n {
        0 -> "zero"
        1..=9 -> "single digit"
        10..=99 -> "double digit"
        _ -> "large"
    }
}

fn bool_to_str(b: bool) -> &str {
    match b {
        true -> "yes"
        false -> "no"
    }
}

// Tuple pattern matching
fn process_pair(pair: (i32, i32)) -> i32 {
    match pair {
        (0, 0) -> 0
        (x, 0) -> x
        (0, y) -> y
        (x, y) -> x + y
    }
}

fn main() {
    let name = color_name(Color::Red)
    let kind = classify_number(42)
    let answer = bool_to_str(true)
    println(name)
}
