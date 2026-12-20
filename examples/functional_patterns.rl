// Functional Programming Patterns in MyLang
//
// Higher-order functions, function composition, pipelines,
// and functional data transformations.

// ── Higher-Order Functions ───────────────────────────────────

// A function that takes a function and applies it to each element
fn map_vec(data: &Vec<i32>, f: fn(i32) -> i32) -> Vec<i32> {
    let mut result = Vec::new()
    let mut i = 0
    while i < data.len() {
        result.push(f(data.get(i)))
        i = i + 1
    }
    result
}

// Filter elements that satisfy a predicate
fn filter_vec(data: &Vec<i32>, pred: fn(i32) -> bool) -> Vec<i32> {
    let mut result = Vec::new()
    let mut i = 0
    while i < data.len() {
        let val = data.get(i)
        if pred(val) {
            result.push(val)
        }
        i = i + 1
    }
    result
}

// Fold / reduce
fn fold_vec(data: &Vec<i32>, init: i32, f: fn(i32, i32) -> i32) -> i32 {
    let mut acc = init
    let mut i = 0
    while i < data.len() {
        acc = f(acc, data.get(i))
        i = i + 1
    }
    acc
}

// Find first element matching predicate
fn find_vec(data: &Vec<i32>, pred: fn(i32) -> bool) -> Option<i32> {
    let mut i = 0
    while i < data.len() {
        let val = data.get(i)
        if pred(val) {
            return Some(val)
        }
        i = i + 1
    }
    None
}

// Check if all elements satisfy a predicate
fn all_vec(data: &Vec<i32>, pred: fn(i32) -> bool) -> bool {
    let mut i = 0
    while i < data.len() {
        if !pred(data.get(i)) {
            return false
        }
        i = i + 1
    }
    true
}

// Check if any element satisfies a predicate
fn any_vec(data: &Vec<i32>, pred: fn(i32) -> bool) -> bool {
    let mut i = 0
    while i < data.len() {
        if pred(data.get(i)) {
            return true
        }
        i = i + 1
    }
    false
}

// Count elements matching a predicate
fn count_vec(data: &Vec<i32>, pred: fn(i32) -> bool) -> i32 {
    let mut count = 0
    let mut i = 0
    while i < data.len() {
        if pred(data.get(i)) {
            count = count + 1
        }
        i = i + 1
    }
    count
}

// ── Function Composition ─────────────────────────────────────

// Compose two functions: f(g(x))
fn compose(f: fn(i32) -> i32, g: fn(i32) -> i32) -> fn(i32) -> i32 {
    |x: i32| -> i32 { f(g(x)) }
}

// Apply a function n times: f(f(f(...(x))))
fn apply_n(f: fn(i32) -> i32, n: i32, x: i32) -> i32 {
    let mut result = x
    let mut i = 0
    while i < n {
        result = f(result)
        i = i + 1
    }
    result
}

// ── Pipeline Helper ──────────────────────────────────────────

// Chain operations on a vector: map → filter → fold
fn pipeline_sum_of_squares_of_evens(data: &Vec<i32>) -> i32 {
    let evens = filter_vec(data, |x: i32| -> bool { x % 2 == 0 })
    let squares = map_vec(&evens, |x: i32| -> i32 { x * x })
    fold_vec(&squares, 0, |a: i32, b: i32| -> i32 { a + b })
}

// ── Currying (manual) ────────────────────────────────────────

// Since MyLang doesn't have auto-currying, we do it manually
// by returning closures that capture arguments.

fn add(a: i32) -> fn(i32) -> i32 {
    |b: i32| -> i32 { a + b }
}

fn multiply(a: i32) -> fn(i32) -> i32 {
    |b: i32| -> i32 { a * b }
}

fn clamp(lo: i32, hi: i32) -> fn(i32) -> i32 {
    move |x: i32| -> i32 {
        if x < lo { lo }
        else if x > hi { hi }
        else { x }
    }
}

// ── Functional Data Transforms ───────────────────────────────

fn zip_with(a: &Vec<i32>, b: &Vec<i32>, f: fn(i32, i32) -> i32) -> Vec<i32> {
    let len = if a.len() < b.len() { a.len() } else { b.len() }
    let mut result = Vec::new()
    let mut i = 0
    while i < len {
        result.push(f(a.get(i), b.get(i)))
        i = i + 1
    }
    result
}

fn flat_map_range(data: &Vec<i32>, f: fn(i32) -> Vec<i32>) -> Vec<i32> {
    let mut result = Vec::new()
    let mut i = 0
    while i < data.len() {
        let mapped = f(data.get(i))
        let mut j = 0
        while j < mapped.len() {
            result.push(mapped.get(j))
            j = j + 1
        }
        i = i + 1
    }
    result
}

fn take_while_vec(data: &Vec<i32>, pred: fn(i32) -> bool) -> Vec<i32> {
    let mut result = Vec::new()
    let mut i = 0
    while i < data.len() {
        let val = data.get(i)
        if !pred(val) {
            return result
        }
        result.push(val)
        i = i + 1
    }
    result
}

// ── Main ─────────────────────────────────────────────────────

fn main() {
    let nums = vec![1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

    // --- Map ---
    println("=== Higher-Order Functions ===")

    let doubled = map_vec(&nums, |x: i32| -> i32 { x * 2 })
    println("Doubled: {:?}", doubled)

    let squared = map_vec(&nums, |x: i32| -> i32 { x * x })
    println("Squared: {:?}", squared)

    // --- Filter ---
    let evens = filter_vec(&nums, |x: i32| -> bool { x % 2 == 0 })
    println("Evens: {:?}", evens)

    let big = filter_vec(&nums, |x: i32| -> bool { x > 5 })
    println("Greater than 5: {:?}", big)

    // --- Fold ---
    let sum = fold_vec(&nums, 0, |a: i32, b: i32| -> i32 { a + b })
    println("Sum: {}", sum)

    let product = fold_vec(&nums, 1, |a: i32, b: i32| -> i32 { a * b })
    println("Product: {}", product)

    let max = fold_vec(&nums, 0, |a: i32, b: i32| -> i32 { if a > b { a } else { b } })
    println("Max: {}", max)

    // --- Find ---
    match find_vec(&nums, |x: i32| -> bool { x > 7 }) {
        Some(v) -> println("First > 7: {}", v)
        None -> println("None found > 7")
    }

    // --- All / Any ---
    let all_positive = all_vec(&nums, |x: i32| -> bool { x > 0 })
    println("All positive? {}", all_positive)

    let any_even = any_vec(&nums, |x: i32| -> bool { x % 2 == 0 })
    println("Any even? {}", any_even)

    // --- Count ---
    let even_count = count_vec(&nums, |x: i32| -> bool { x % 2 == 0 })
    println("Count of evens: {}", even_count)

    // --- Composition ---
    println("\n=== Function Composition ===")

    let add_one = |x: i32| -> i32 { x + 1 }
    let double = |x: i32| -> i32 { x * 2 }

    // compose(double, add_one)(5) = double(add_one(5)) = double(6) = 12
    let double_after_add = compose(double, add_one)
    println("compose(double, add_one)(5) = {}", double_after_add(5))

    // compose(add_one, double)(5) = add_one(double(5)) = add_one(10) = 11
    let add_after_double = compose(add_one, double)
    println("compose(add_one, double)(5) = {}", add_after_double(5))

    // Apply increment 5 times
    let result = apply_n(add_one, 5, 0)
    println("apply_n(+1, 5, 0) = {}", result)

    // Apply doubling 4 times: 1 → 2 → 4 → 8 → 16
    let result2 = apply_n(double, 4, 1)
    println("apply_n(*2, 4, 1) = {}", result2)

    // --- Pipeline ---
    println("\n=== Pipeline ===")

    let result = pipeline_sum_of_squares_of_evens(&nums)
    println("Sum of squares of evens [1..10]: {}", result)
    // evens: 2,4,6,8,10 → squares: 4,16,36,64,100 → sum: 220

    // --- Curried Functions ---
    println("\n=== Currying ===")

    let add5 = add(5)
    let mul3 = multiply(3)
    let clamp_0_100 = clamp(0, 100)

    println("add5(10) = {}", add5(10))
    println("mul3(7) = {}", mul3(7))
    println("clamp(0,100)(150) = {}", clamp_0_100(150))
    println("clamp(0,100)(-5) = {}", clamp_0_100(-5))
    println("clamp(0,100)(50) = {}", clamp_0_100(50))

    // Compose curried functions
    let add5_then_mul3 = compose(mul3, add5)
    println("add5_then_mul3(10) = {}", add5_then_mul3(10))
    // add5(10) = 15, mul3(15) = 45

    // --- Zip ---
    println("\n=== Zip With ===")

    let a = vec![1, 2, 3, 4]
    let b = vec![10, 20, 30, 40]
    let sums = zip_with(&a, &b, |x: i32, y: i32| -> i32 { x + y })
    println("Sums: {:?}", sums)

    let products = zip_with(&a, &b, |x: i32, y: i32| -> i32 { x * y })
    println("Products: {:?}", products)

    // --- Take While ---
    println("\n=== Take While ===")
    let ascending = vec![1, 2, 3, 5, 8, 4, 2, 1]
    let prefix = take_while_vec(&ascending, |x: i32| -> bool { x < 6 })
    println("Take while < 6: {:?}", prefix)
}
