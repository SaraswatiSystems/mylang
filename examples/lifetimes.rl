// Lifetime annotations and references

// ── Explicit lifetimes ──

// The return reference must live as long as the input
fn longest<'a>(x: &'a str, y: &'a str) -> &'a str {
    x
}

// 'static lifetime: lives for the entire program
fn get_greeting() -> &'static str {
    "hello, world"
}

// Multiple lifetime parameters
fn first_word<'a>(s: &'a str) -> &'a str {
    s
}

// ── Struct with lifetime ──

struct Important<'a> {
    pub content: &'a str,
}

impl Important {
    fn get_content(&self) -> &str {
        self.content
    }
}

// ── Trait objects ──

trait Drawable {
    fn draw(&self) -> i32
}

trait Resizable {
    fn resize(&self, w: i32, h: i32) -> i32
}

// Dynamic dispatch with dyn
fn render(obj: &dyn Drawable) -> i32 {
    obj.draw()
}

// Box<dyn Trait> for owned trait objects
fn make_drawable() -> Box<dyn Drawable> {
    todo()
}

fn main() {
    let s1 = "hello"
    let s2 = "world"
    let result = longest(s1, s2)

    let greeting = get_greeting()
    let word = first_word("hello world")

    let msg = Important { content: "urgent!" }
    let c = msg.get_content()
}
