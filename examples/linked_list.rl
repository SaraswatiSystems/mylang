// linked_list.rl — Singly-linked list using recursive enums in MyLang
//
// This example demonstrates how to build a functional-style singly-linked
// list using a recursive enum with Box<T> for heap indirection. It covers:
//   - Recursive enum definitions
//   - Pattern matching on recursive structures
//   - Generic types with trait bounds
//   - Recursive traversal functions
//
// Without Box, a recursive enum would have infinite size at compile time.
// Box<T> provides the necessary indirection by storing the tail on the heap.

import std.mem.Box

// ── The List Type ────────────────────────────────────────────────────────────
//
// A singly-linked list is either:
//   - Cons(head, tail): a node holding a value and a pointer to the rest
//   - Nil: the empty list (base case)

enum List<T> {
    Cons(T, Box<List<T>>),
    Nil,
}

// ── Construction Helpers ─────────────────────────────────────────────────────

// Create an empty list
fn empty<T>() -> List<T> {
    List::Nil
}

// Create a single-element list
fn singleton<T>(value: T) -> List<T> {
    List::Cons(value, Box::new(List::Nil))
}

// Prepend an element to the front of a list (O(1))
fn push_front<T>(value: T, list: List<T>) -> List<T> {
    List::Cons(value, Box::new(list))
}

// Build a list from individual pushes: 1 -> 2 -> 3 -> Nil
fn build_sample_list() -> List<i32> {
    let list = empty()
    let list = push_front(3, list)
    let list = push_front(2, list)
    let list = push_front(1, list)
    list
}

// ── Traversal and Query ──────────────────────────────────────────────────────

// Compute the length of a list by recursive traversal
fn len<T>(list: &List<T>) -> i32 {
    match list {
        List::Cons(_, tail) -> 1 + len(tail.deref()),
        List::Nil -> 0,
    }
}

// Check if the list is empty
fn is_empty<T>(list: &List<T>) -> bool {
    match list {
        List::Cons(_, _) -> false,
        List::Nil -> true,
    }
}

// Get the head (first element) of a list, if any
fn head(list: &List<i32>) -> Option<i32> {
    match list {
        List::Cons(value, _) -> Some(*value),
        List::Nil -> None,
    }
}

// Check if the list contains a given value
fn contains(list: &List<i32>, target: i32) -> bool {
    match list {
        List::Cons(value, tail) -> {
            if *value == target {
                true
            } else {
                contains(tail.deref(), target)
            }
        },
        List::Nil -> false,
    }
}

// Sum all elements in an integer list
fn sum(list: &List<i32>) -> i32 {
    match list {
        List::Cons(value, tail) -> *value + sum(tail.deref()),
        List::Nil -> 0,
    }
}

// Find the maximum value in a non-empty integer list
fn max_value(list: &List<i32>) -> Option<i32> {
    match list {
        List::Cons(value, tail) -> {
            match max_value(tail.deref()) {
                Some(tail_max) -> {
                    if *value > tail_max {
                        Some(*value)
                    } else {
                        Some(tail_max)
                    }
                },
                None -> Some(*value),
            }
        },
        List::Nil -> None,
    }
}

// Count how many elements satisfy a predicate
fn count_if(list: &List<i32>, predicate: fn(i32) -> bool) -> i32 {
    match list {
        List::Cons(value, tail) -> {
            let add = if predicate(*value) { 1 } else { 0 }
            add + count_if(tail.deref(), predicate)
        },
        List::Nil -> 0,
    }
}

// ── Display ──────────────────────────────────────────────────────────────────

// Convert the list to a human-readable string: [1, 2, 3]
fn list_to_string(list: &List<i32>) -> String {
    let mut result = "[".to_string()
    list_to_string_inner(list, &mut result, true)
    result.push_str("]")
    result
}

fn list_to_string_inner(list: &List<i32>, result: &mut String, first: bool) {
    match list {
        List::Cons(value, tail) -> {
            if !first {
                result.push_str(", ")
            }
            result.push_str(&value.to_string())
            list_to_string_inner(tail.deref(), result, false)
        },
        List::Nil -> {},
    }
}

// ── Transformation ───────────────────────────────────────────────────────────

// Create a new list with a function applied to each element
fn map(list: &List<i32>, f: fn(i32) -> i32) -> List<i32> {
    match list {
        List::Cons(value, tail) -> {
            List::Cons(f(*value), Box::new(map(tail.deref(), f)))
        },
        List::Nil -> List::Nil,
    }
}

// Filter elements that satisfy a predicate
fn filter(list: &List<i32>, predicate: fn(i32) -> bool) -> List<i32> {
    match list {
        List::Cons(value, tail) -> {
            if predicate(*value) {
                List::Cons(*value, Box::new(filter(tail.deref(), predicate)))
            } else {
                filter(tail.deref(), predicate)
            }
        },
        List::Nil -> List::Nil,
    }
}

// ── Entry Point ──────────────────────────────────────────────────────────────

fn main() {
    println("=== Singly-Linked List Demo ===")

    // Build a list: 1 -> 2 -> 3 -> 4 -> 5 -> Nil
    let list = empty()
    let list = push_front(5, list)
    let list = push_front(4, list)
    let list = push_front(3, list)
    let list = push_front(2, list)
    let list = push_front(1, list)

    println("List: {}", list_to_string(&list))       // [1, 2, 3, 4, 5]
    println("Length: {}", len(&list))                 // 5
    println("Is empty: {}", is_empty(&list))          // false
    println("Sum: {}", sum(&list))                    // 15

    // Head element
    match head(&list) {
        Some(h) -> println("Head: {}", h),           // 1
        None -> println("List is empty"),
    }

    // Search
    println("Contains 3: {}", contains(&list, 3))    // true
    println("Contains 9: {}", contains(&list, 9))    // false

    // Maximum value
    match max_value(&list) {
        Some(m) -> println("Max: {}", m),            // 5
        None -> println("No max (empty list)"),
    }

    // Count even numbers
    let is_even = |x: i32| x % 2 == 0
    println("Even count: {}", count_if(&list, is_even))  // 2

    // Transform: double each element
    let doubled = map(&list, |x| x * 2)
    println("Doubled: {}", list_to_string(&doubled))     // [2, 4, 6, 8, 10]

    // Filter: keep only odd elements
    let odds = filter(&list, |x| x % 2 != 0)
    println("Odds: {}", list_to_string(&odds))           // [1, 3, 5]

    // Empty list edge cases
    let empty_list: List<i32> = empty()
    println("\nEmpty list length: {}", len(&empty_list))  // 0
    println("Empty list is empty: {}", is_empty(&empty_list))  // true

    // Singleton list
    let single = singleton(42)
    println("Singleton: {}", list_to_string(&single))    // [42]
    println("Singleton sum: {}", sum(&single))           // 42
}
