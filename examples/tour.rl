// Hello World in MyLang
import std.io

/// Main entry point
fn main() {
    let message = "Hello, World!"
    println(message)
}

// A simple function
fn add(a: i32, b: i32) -> i32 = a + b

// Pattern matching with ->
fn describe(n: i32) -> &str {
    match n {
        0 -> "zero"
        1 | 2 | 3 -> "small"
        4..=9 -> "medium"
        n if n < 0 -> "negative"
        _ -> "large"
    }
}

// Struct with methods
struct Point {
    x: f64
    y: f64
}

impl Point {
    fn new(x: f64, y: f64) -> Point {
        Point { x, y }
    }

    fn distance(&self) -> f64 {
        (self.x * self.x + self.y * self.y).sqrt()
    }
}

// Standalone method syntax
fn Point.translate(&mut self, dx: f64, dy: f64) {
    self.x += dx
    self.y += dy
}

// Using attributes
@derive(Debug, Clone)
struct Color(u8, u8, u8)

// Error handling with Result and ?
fn divide(a: f64, b: f64) -> Result<f64, String> {
    if b == 0.0 {
        Err("division by zero".to_string())
    } else {
        Ok(a / b)
    }
}

fn calculate() -> Result<f64, String> {
    let x = divide(10.0, 2.0)?
    let y = divide(20.0, 4.0)?
    Ok(x + y)
}

// Closures and iterators
fn demo_closures() {
    let numbers = vec![1, 2, 3, 4, 5]
    let doubled = numbers.iter()
        .map(|x| x * 2)
        .filter(|x| x > 4)
        .collect()

    let factor = 3
    let multiply = |x| x * factor

    // Logical operators (both forms)
    let result = true && false
    let same = true and false
    let either = true || false
    let also = true or false
}

// Loops with labels
fn search(matrix: &[[i32; 3]; 3], target: i32) -> bool {
    'outer: for row in matrix {
        for val in row {
            if *val == target {
                break 'outer
            }
        }
    }
    false
}

// Async function
async fn fetch(url: &str) -> Result<String, Error> {
    let response = http_get(url).await?
    Ok(response.body)
}

// Enum with variants
enum Shape {
    Circle(f64)
    Rectangle { width: f64, height: f64 }
    Point
}

// Generics with trait bounds
fn max<T: Ord>(a: T, b: T) -> T {
    if a > b { a } else { b }
}

// Hex, octal, binary literals
const MAX_SIZE: usize = 0xFF_FF
const PERMISSIONS: u32 = 0o755
const FLAGS: u8 = 0b1010_0101

// Raw strings
fn raw_example() {
    let regex = r"\d+\.\d+"
    let json = r#"{"key": "value"}"#
}
