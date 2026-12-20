// generics.rl — Generic programming in MyLang
//
// MyLang supports generic functions, structs, and enums with type parameters
// and trait bounds.

// ── Generic Functions ──────────────────────────────────────────────────────

// A generic function works with any type T
fn identity<T>(x: T) -> T {
    x
}

// A generic function with a trait bound
fn largest<T: PartialOrd>(a: T, b: T) -> T {
    if a > b { a } else { b }
}

// Multiple type parameters
fn pair<A, B>(a: A, b: B) -> (A, B) {
    (a, b)
}

// Single-expression generic function
fn double_ref<T: Clone>(x: &T) -> T = (*x).clone()

// ── Generic Structs ────────────────────────────────────────────────────────

// A generic wrapper struct
struct Wrapper<T> {
    value: T,
}

impl<T> Wrapper<T> {
    fn new(value: T) -> Wrapper<T> {
        Wrapper { value: value }
    }

    fn get(&self) -> &T {
        &self.value
    }
}

impl<T: Clone> Wrapper<T> {
    fn cloned_value(&self) -> T {
        self.value.clone()
    }
}

// A generic stack using Vec
struct Stack<T> {
    items: Vec<T>,
}

impl<T> Stack<T> {
    fn new() -> Stack<T> {
        Stack { items: Vec::new() }
    }

    fn push(&mut self, item: T) {
        self.items.push(item)
    }

    fn len(&self) -> u64 {
        self.items.len()
    }

    fn is_empty(&self) -> bool {
        self.items.is_empty()
    }
}

// ── Generic Enums ──────────────────────────────────────────────────────────

// Pair of two values of possibly different types
enum Either<L, R> {
    Left(L),
    Right(R),
}

fn describe_either<L, R>(e: Either<L, R>) -> &str {
    match e {
        Either::Left(_) -> "left variant",
        Either::Right(_) -> "right variant",
    }
}

// ── Trait Bounds ───────────────────────────────────────────────────────────

// Multiple bounds on a single type parameter
fn clone_and_compare<T: Clone + PartialEq>(a: T, b: T) -> bool {
    let a2 = a.clone()
    a2 == b
}

// Where clause syntax (equivalent to inline bounds)
fn sum_display<T>(items: Vec<T>) -> i32
where
    T: Debug + Clone,
{
    items.len() as i32
}

// ── Type Parameter Constraints ─────────────────────────────────────────────

// Bound enforcement: if T doesn't implement the required trait,
// the compiler will report an error at the call site.
fn print_if_debug<T: Debug>(value: T) {
    // Would call display/debug formatting here
}

fn main() {
    // Generic function calls — type is inferred from arguments
    let x = identity(42)           // T = i32
    let s = identity("hello")      // T = &str
    let big = largest(10, 20)      // T = i32

    // Generic struct usage
    let w = Wrapper::new(100)
    let v = w.get()

    // Generic stack
    let mut stack: Stack<i32> = Stack::new()
    stack.push(1)
    stack.push(2)
    stack.push(3)
    let size = stack.len()    // 3

    // Generic enum
    let left: Either<i32, &str> = Either::Left(42)
    let right: Either<i32, &str> = Either::Right("hello")
    let d1 = describe_either(left)   // "left variant"
    let d2 = describe_either(right)  // "right variant"

    println(size)
}
