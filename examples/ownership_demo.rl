// ownership_demo.rl — Ownership and Borrowing in MyLang
//
// MyLang uses an ownership system inspired by Rust to manage memory safely
// without a garbage collector. Every value has exactly one owner, and when
// the owner goes out of scope, the value is dropped (freed).
//
// This file demonstrates:
//   - Move semantics (transferring ownership)
//   - Copy types (primitives are implicitly copied)
//   - Immutable and mutable borrowing (&T and &mut T)
//   - Scope-based lifetimes
//   - Returning owned values from functions
//   - Passing by reference vs by value

// ── 1. Every Value Has One Owner ─────────────────────────────────────────
//
// When you bind a value with `let`, the variable becomes its owner.
// When the owner goes out of scope, MyLang automatically drops the value.

fn demo_single_owner() {
    let greeting = "hello, world".to_string()
    // `greeting` owns the heap-allocated String.
    // At the end of this function, `greeting` is dropped and memory is freed.
    println("Owner: {}", greeting)
}

// ── 2. Move Semantics ────────────────────────────────────────────────────
//
// Assigning a non-Copy value to another variable MOVES ownership.
// The original variable becomes invalid after the move.

fn demo_move() {
    let original = "owned data".to_string()
    let moved = original
    // `original` has been moved into `moved`. Using `original` here
    // would cause a compile-time error: "use of moved value: original"

    println("After move: {}", moved)
    // Only `moved` is valid. `original` is gone.
}

// Move also happens when passing a value to a function by value.
fn consume_string(s: String) {
    println("Consumed: {}", s)
    // `s` is dropped here when the function returns.
}

fn demo_move_into_function() {
    let data = "function food".to_string()
    consume_string(data)
    // `data` was moved into `consume_string`. It is no longer usable here.
    // Uncommenting the next line would be a compile error:
    // println(data)
}

// ── 3. Copy Types — Primitives Are Copied, Not Moved ─────────────────────
//
// Types that implement the Copy trait (integers, floats, booleans, chars,
// and shared references &T) are implicitly copied on assignment.
// The original remains valid.

fn demo_copy_types() {
    // Integers are Copy
    let x: i32 = 42
    let y = x       // `x` is copied into `y`; both are valid
    println("x = {}, y = {}", x, y)

    // Booleans are Copy
    let flag = true
    let flag2 = flag
    println("flag = {}, flag2 = {}", flag, flag2)

    // Floating point numbers are Copy
    let pi: f64 = 3.14159
    let tau = pi * 2.0
    println("pi = {}, tau = {}", pi, tau)

    // Shared references (&T) are Copy — you can copy the reference freely
    let s = "hello".to_string()
    let r1 = &s
    let r2 = r1     // copies the reference, not the String
    println("r1 = {}, r2 = {}", r1, r2)
}

// ── 4. Immutable Borrowing (&T) ──────────────────────────────────────────
//
// Borrowing lets you access a value without taking ownership.
// An immutable borrow (&T) gives read-only access.
// You can have multiple immutable borrows at the same time.

fn print_length(s: &String) {
    // `s` is a borrowed reference — this function does NOT own the String
    println("Length: {}", s.len())
}

fn demo_immutable_borrow() {
    let message = "hello, borrowing!".to_string()

    // Create multiple immutable borrows — this is allowed
    let r1 = &message
    let r2 = &message
    let r3 = &message

    println("r1: {}", r1)
    println("r2: {}", r2)
    println("r3: {}", r3)

    // Pass by reference to a function — `message` is not consumed
    print_length(&message)

    // `message` is still valid because we only borrowed it
    println("Still have message: {}", message)
}

// ── 5. Mutable Borrowing (&mut T) ────────────────────────────────────────
//
// A mutable borrow (&mut T) gives read-write access. The key rule:
// you can have EITHER one mutable borrow OR any number of immutable
// borrows, but NOT both at the same time.

fn append_exclamation(s: &mut String) {
    // We can modify `s` because we have a mutable reference
    s.push_str("!")
}

fn demo_mutable_borrow() {
    let mut text = "hello".to_string()

    // One mutable borrow at a time
    let r = &mut text
    // While `r` exists, no other borrows of `text` are allowed.
    // let r2 = &text    // ERROR: can't borrow as immutable while mutably borrowed

    // Modify through a mutable reference
    append_exclamation(&mut text)
    println("After mutation: {}", text)   // "hello!"

    // After the mutable borrow ends, we can borrow again
    let r2 = &text
    println("Immutable again: {}", r2)
}

// ── 6. Scope-Based Lifetimes ─────────────────────────────────────────────
//
// References are only valid while the value they point to is alive.
// MyLang tracks this via lifetimes (scopes). A reference cannot outlive
// the value it borrows from.

fn demo_lifetimes() {
    let placeholder = 0
    let outer_ref = &placeholder

    {
        let inner_val = 42
        // This reference is valid within this block
        let r = &inner_val
        println("Inner ref: {}", r)
        // `inner_val` is dropped at the end of this block
    }
    // Using `inner_ref` here would be an error — `inner_val` is gone.

    // Correct usage: the referent outlives the reference
    let long_lived = 100
    let safe_ref = &long_lived
    println("Safe ref: {}", safe_ref)
}

// ── 7. Returning Owned Values ────────────────────────────────────────────
//
// Functions can return owned values, transferring ownership to the caller.
// This is the standard way to create and hand back new data.

fn create_greeting(name: &str) -> String {
    // Build a new String and return it — ownership moves to the caller
    let mut s = "Hello, ".to_string()
    s.push_str(name)
    s.push_str("!")
    s
}

fn demo_return_ownership() {
    let greeting = create_greeting("MyLang")
    // We now own `greeting` — it lives until this scope ends
    println("{}", greeting)

    // We can pass it on (move) or borrow it
    let borrowed = &greeting
    println("Borrowed: {}", borrowed)
}

// ── 8. Passing by Reference vs by Value ──────────────────────────────────
//
// By value: the function takes ownership. Caller loses access.
// By reference: the function borrows. Caller keeps ownership.
// Choose based on whether the function needs to own the data.

fn by_value(s: String) -> u64 {
    // We own `s` here. It will be dropped when we return (unless we return it).
    s.len()
}

fn by_reference(s: &String) -> u64 {
    // We borrow `s`. The caller still owns it.
    s.len()
}

fn by_mut_reference(s: &mut String) {
    // We have exclusive mutable access. The caller still owns it.
    s.push_str(" (modified)")
}

fn demo_passing_strategies() {
    let mut data = "important data".to_string()

    // By reference — data survives the call
    let len1 = by_reference(&data)
    println("Length by ref: {}", len1)
    println("Still have data: {}", data)

    // By mutable reference — data is modified in place
    by_mut_reference(&mut data)
    println("After mut ref: {}", data)

    // By value — data is consumed
    let len2 = by_value(data)
    println("Length by value: {}", len2)
    // `data` is no longer available here — it was moved into `by_value`
}

// ── 9. Ownership in Structs ──────────────────────────────────────────────
//
// Structs own their fields. When a struct is dropped, all fields are dropped.
// Moving a field out of a struct partially moves it.

struct User {
    name: String,
    age: i32,
}

impl User {
    fn new(name: String, age: i32) -> User {
        User { name: name, age: age }
    }

    // Takes &self — borrows the User, does not consume it
    fn display(&self) {
        println("User: {} (age {})", self.name, self.age)
    }

    // Takes self — consumes the User, takes ownership
    fn into_name(self) -> String {
        self.name
    }
}

fn demo_struct_ownership() {
    let user = User::new("Alice".to_string(), 30)

    // Borrow — user remains valid
    user.display()

    // Move — user is consumed; only the name survives
    let name = user.into_name()
    println("Extracted name: {}", name)
    // `user` is no longer valid — it was consumed by `into_name`
}

// ── Entry Point ──────────────────────────────────────────────────────────

fn main() {
    println("=== Single Owner ===")
    demo_single_owner()

    println("\n=== Move Semantics ===")
    demo_move()
    demo_move_into_function()

    println("\n=== Copy Types ===")
    demo_copy_types()

    println("\n=== Immutable Borrowing ===")
    demo_immutable_borrow()

    println("\n=== Mutable Borrowing ===")
    demo_mutable_borrow()

    println("\n=== Scope-Based Lifetimes ===")
    demo_lifetimes()

    println("\n=== Returning Owned Values ===")
    demo_return_ownership()

    println("\n=== Passing Strategies ===")
    demo_passing_strategies()

    println("\n=== Struct Ownership ===")
    demo_struct_ownership()
}
