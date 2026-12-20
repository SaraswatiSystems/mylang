// trait_system.rl — Comprehensive trait system guide for MyLang
//
// Traits define shared behavior (interfaces) that types can implement.
// They enable polymorphism, operator overloading, and dynamic dispatch.

// ── Defining Traits ────────────────────────────────────────────────────────

// A simple trait with required methods
trait Greet {
    fn greet(&self) -> &str
    fn farewell(&self) -> &str
}

// Trait with a default method implementation
trait Describe {
    fn name(&self) -> &str
    fn describe(&self) -> &str {
        // Default: uses name()
        self.name()
    }
}

// Trait inheritance (supertraits)
trait Animal: Greet + Describe {
    fn sound(&self) -> &str
}

// ── Implementing Traits ────────────────────────────────────────────────────

struct Dog {
    name: String,
}

impl Greet for Dog {
    fn greet(&self) -> &str {
        "Woof! Hello!"
    }

    fn farewell(&self) -> &str {
        "Woof! Goodbye!"
    }
}

impl Describe for Dog {
    fn name(&self) -> &str {
        "Dog"
    }
    // describe() uses the default — returns "Dog"
}

impl Animal for Dog {
    fn sound(&self) -> &str {
        "Woof"
    }
}

struct Cat {
    name: String,
}

impl Greet for Cat {
    fn greet(&self) -> &str {
        "Meow! Hello!"
    }
    fn farewell(&self) -> &str {
        "Meow! Bye!"
    }
}

impl Describe for Cat {
    fn name(&self) -> &str {
        "Cat"
    }
}

impl Animal for Cat {
    fn sound(&self) -> &str {
        "Meow"
    }
}

// ── Trait Bounds ───────────────────────────────────────────────────────────

// Function accepting any type that implements Greet
fn make_greet(g: &Greet) -> &str {
    g.greet()
}

// Generic function with trait bounds
fn announce<T: Animal>(animal: &T) {
    animal.greet()
    animal.sound()
}

// Multiple bounds
fn clone_and_greet<T: Greet + Clone>(item: T) -> T {
    item.greet()
    item.clone()
}

// ── Dynamic Dispatch (dyn Trait) ───────────────────────────────────────────
//
// dyn Trait creates a fat pointer (data ptr + vtable ptr) that allows
// calling trait methods without knowing the concrete type at compile time.

trait Drawable {
    fn draw(&self)
    fn bounding_box(&self) -> (i32, i32, i32, i32)
}

struct Circle {
    x: i32,
    y: i32,
    radius: i32,
}

impl Drawable for Circle {
    fn draw(&self) {
        // Draw a circle at (x, y) with given radius
    }
    fn bounding_box(&self) -> (i32, i32, i32, i32) {
        (self.x - self.radius, self.y - self.radius,
         self.x + self.radius, self.y + self.radius)
    }
}

struct Rectangle {
    x: i32,
    y: i32,
    w: i32,
    h: i32,
}

impl Drawable for Rectangle {
    fn draw(&self) {
        // Draw a rectangle
    }
    fn bounding_box(&self) -> (i32, i32, i32, i32) {
        (self.x, self.y, self.x + self.w, self.y + self.h)
    }
}

// Return a dyn Trait object — the caller doesn't know the concrete type
fn make_shape(is_circle: bool) -> i32 {
    // In practice, we'd return Box<dyn Drawable> — simplified here
    42
}

// ── Operator Overloading via Traits ────────────────────────────────────────

struct Vec2 {
    x: i32,
    y: i32,
}

impl Add for Vec2 {
    fn add(self, other: Vec2) -> Vec2 {
        Vec2 { x: self.x + other.x, y: self.y + other.y }
    }
}

impl PartialEq for Vec2 {
    fn eq(self, other: Vec2) -> bool {
        self.x == other.x and self.y == other.y
    }
}

// ── @derive Attribute ──────────────────────────────────────────────────────
//
// @derive automatically registers standard trait impls for a struct or enum.

@derive(Clone, Debug, PartialEq)
struct Color {
    r: u8,
    g: u8,
    b: u8,
}

@derive(Clone, Copy, Debug, PartialEq, Eq, Hash)
enum Direction {
    North,
    South,
    East,
    West,
}

// ── Object Safety ─────────────────────────────────────────────────────────
//
// A trait is object-safe (usable as `dyn Trait`) if:
//   - All methods take `&self` or `&mut self` (not `self` by value)
//   - No methods have generic type parameters

// Object-safe: all methods take &self
trait Serializable {
    fn serialize(&self) -> String
}

// NOT object-safe (self by value) — compiler emits a warning:
// trait Consume { fn consume(self) }

// ── Standard Traits ────────────────────────────────────────────────────────

// The following standard traits are built-in and recognized:
//
//   Copy    — type can be copied bit-for-bit (primitives, &T)
//   Clone   — type can be explicitly cloned (.clone())
//   Debug   — type can be debug-formatted
//   Display — type can be user-formatted
//   PartialEq, Eq — equality comparison (==, !=)
//   PartialOrd, Ord — ordering comparison (<, <=, >, >=)
//   Hash    — type can be hashed (for HashMap keys)
//   Default — type has a default value
//   From, Into — type conversion
//   Iterator — iteration protocol (fn next(&mut self) -> Option<T>)
//   Drop    — custom cleanup code (fn drop(&mut self))
//   Add, Sub, Mul, Div, Rem — arithmetic operator overloading

fn main() {
    let d = Dog { name: "Rex".to_string() }
    let greeting = d.greet()    // "Woof! Hello!"
    let desc = d.describe()     // "Dog" (default impl)

    let v1 = Vec2 { x: 1, y: 2 }
    let v2 = Vec2 { x: 3, y: 4 }
    let v3 = v1 + v2            // Vec2 { x: 4, y: 6 } via Add trait

    let c1 = Color { r: 255, g: 0, b: 0 }
    let c2 = c1.clone()
    let same = c1 == c2         // true via PartialEq

    println(greeting)
}
