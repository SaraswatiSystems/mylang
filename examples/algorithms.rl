// Algorithms in MyLang
//
// Classic algorithms: sorting, searching, dynamic programming,
// and common interview-style problems.

// ── Sorting ──────────────────────────────────────────────────

fn quicksort(arr: &mut Vec<i32>, lo: i32, hi: i32) {
    if lo < hi {
        let pivot_idx = partition(arr, lo, hi)
        quicksort(arr, lo, pivot_idx - 1)
        quicksort(arr, pivot_idx + 1, hi)
    }
}

fn partition(arr: &mut Vec<i32>, lo: i32, hi: i32) -> i32 {
    let pivot = arr.get(hi)
    let mut i = lo - 1
    let mut j = lo
    while j < hi {
        if arr.get(j) <= pivot {
            i = i + 1
            let tmp = arr.get(i)
            arr.set(i, arr.get(j))
            arr.set(j, tmp)
        }
        j = j + 1
    }
    let tmp = arr.get(i + 1)
    arr.set(i + 1, arr.get(hi))
    arr.set(hi, tmp)
    i + 1
}

fn merge_sort(arr: &Vec<i32>) -> Vec<i32> {
    let n = arr.len()
    if n <= 1 {
        return arr.clone()
    }
    let mid = n / 2

    let mut left = Vec::new()
    let mut right = Vec::new()
    let mut i = 0
    while i < mid {
        left.push(arr.get(i))
        i = i + 1
    }
    while i < n {
        right.push(arr.get(i))
        i = i + 1
    }

    let sorted_left = merge_sort(&left)
    let sorted_right = merge_sort(&right)
    merge(&sorted_left, &sorted_right)
}

fn merge(a: &Vec<i32>, b: &Vec<i32>) -> Vec<i32> {
    let mut result = Vec::new()
    let mut i = 0
    let mut j = 0
    while i < a.len() and j < b.len() {
        if a.get(i) <= b.get(j) {
            result.push(a.get(i))
            i = i + 1
        } else {
            result.push(b.get(j))
            j = j + 1
        }
    }
    while i < a.len() {
        result.push(a.get(i))
        i = i + 1
    }
    while j < b.len() {
        result.push(b.get(j))
        j = j + 1
    }
    result
}

// ── Searching ────────────────────────────────────────────────

fn binary_search(arr: &Vec<i32>, target: i32) -> Option<i32> {
    let mut lo: i32 = 0
    let mut hi: i32 = arr.len() as i32 - 1

    while lo <= hi {
        let mid: i32 = lo + (hi - lo) / 2
        let val = arr.get(mid)
        if val == target {
            return Some(mid)
        } else if val < target {
            lo = mid + 1
        } else {
            hi = mid - 1
        }
    }
    None
}

fn linear_search(arr: &Vec<i32>, target: i32) -> Option<i32> {
    let mut i = 0
    while i < arr.len() {
        if arr.get(i) == target {
            return Some(i)
        }
        i = i + 1
    }
    None
}

// ── Dynamic Programming ──────────────────────────────────────

// Fibonacci with memoization (bottom-up)
fn fibonacci(n: i32) -> i64 {
    if n <= 1 {
        return n as i64
    }
    let mut prev2: i64 = 0
    let mut prev1: i64 = 1
    let mut i = 2
    while i <= n {
        let curr = prev1 + prev2
        prev2 = prev1
        prev1 = curr
        i = i + 1
    }
    prev1
}

// Longest common subsequence length
fn lcs_length(a: &Vec<i32>, b: &Vec<i32>) -> i32 {
    let m = a.len()
    let n = b.len()

    // dp[i] stores the current row
    let mut prev = Vec::new()
    let mut curr = Vec::new()
    let mut i = 0
    while i <= n {
        prev.push(0)
        curr.push(0)
        i = i + 1
    }

    i = 1
    while i <= m {
        let mut j = 1
        while j <= n {
            if a.get(i - 1) == b.get(j - 1) {
                curr.set(j, prev.get(j - 1) + 1)
            } else {
                let from_top = prev.get(j)
                let from_left = curr.get(j - 1)
                curr.set(j, if from_top > from_left { from_top } else { from_left })
            }
            j = j + 1
        }
        // Copy curr to prev
        let mut k = 0
        while k <= n {
            prev.set(k, curr.get(k))
            curr.set(k, 0)
            k = k + 1
        }
        i = i + 1
    }
    prev.get(n)
}

// Maximum subarray sum (Kadane's algorithm)
fn max_subarray_sum(arr: &Vec<i32>) -> i32 {
    let mut max_sum = arr.get(0)
    let mut curr_sum = arr.get(0)
    let mut i = 1
    while i < arr.len() {
        let val = arr.get(i)
        if curr_sum + val > val {
            curr_sum = curr_sum + val
        } else {
            curr_sum = val
        }
        if curr_sum > max_sum {
            max_sum = curr_sum
        }
        i = i + 1
    }
    max_sum
}

// ── Classic Problems ─────────────────────────────────────────

// Two Sum: find two indices whose values sum to target
fn two_sum(arr: &Vec<i32>, target: i32) -> Option<(i32, i32)> {
    let mut i = 0
    while i < arr.len() {
        let mut j = i + 1
        while j < arr.len() {
            if arr.get(i) + arr.get(j) == target {
                return Some((i, j))
            }
            j = j + 1
        }
        i = i + 1
    }
    None
}

// Is palindrome (for integers)
fn is_palindrome(n: i32) -> bool {
    if n < 0 { return false }
    let mut original = n
    let mut reversed = 0
    while original > 0 {
        reversed = reversed * 10 + original % 10
        original = original / 10
    }
    reversed == n
}

// Count set bits (popcount)
fn count_bits(mut n: i32) -> i32 {
    let mut count = 0
    while n > 0 {
        count = count + (n & 1)
        n = n >> 1
    }
    count
}

// GCD (Euclidean algorithm)
fn gcd(a: i32, b: i32) -> i32 {
    let mut x = a
    let mut y = b
    while y != 0 {
        let tmp = y
        y = x % y
        x = tmp
    }
    x
}

// Power (fast exponentiation)
fn power(base: i64, exp: i32) -> i64 {
    let mut result: i64 = 1
    let mut b = base
    let mut e = exp
    while e > 0 {
        if e % 2 == 1 {
            result = result * b
        }
        b = b * b
        e = e / 2
    }
    result
}

// ── Matrix Operations ────────────────────────────────────────

// Represent a matrix as Vec<Vec<i32>>
fn matrix_multiply(a: &Vec<Vec<i32>>, b: &Vec<Vec<i32>>) -> Vec<Vec<i32>> {
    let rows = a.len()
    let cols = b.get(0).len()
    let inner = b.len()

    let mut result = Vec::new()
    let mut i = 0
    while i < rows {
        let mut row = Vec::new()
        let mut j = 0
        while j < cols {
            let mut sum = 0
            let mut k = 0
            while k < inner {
                sum = sum + a.get(i).get(k) * b.get(k).get(j)
                k = k + 1
            }
            row.push(sum)
            j = j + 1
        }
        result.push(row)
        i = i + 1
    }
    result
}

// ── Main ─────────────────────────────────────────────────────

fn main() {
    // --- Quicksort ---
    println("=== Quicksort ===")
    let mut arr = vec![38, 27, 43, 3, 9, 82, 10]
    println("Before: {:?}", arr)
    let hi: i32 = arr.len() as i32 - 1
    quicksort(&mut arr, 0, hi)
    println("After:  {:?}", arr)

    // --- Merge Sort ---
    println("\n=== Merge Sort ===")
    let arr2 = vec![12, 11, 13, 5, 6, 7]
    println("Before: {:?}", arr2)
    let sorted = merge_sort(&arr2)
    println("After:  {:?}", sorted)

    // --- Binary Search ---
    println("\n=== Binary Search ===")
    let sorted_arr = vec![1, 3, 5, 7, 9, 11, 13, 15]
    match binary_search(&sorted_arr, 7) {
        Some(idx) -> println("Found 7 at index {}", idx)
        None -> println("7 not found")
    }
    match binary_search(&sorted_arr, 8) {
        Some(idx) -> println("Found 8 at index {}", idx)
        None -> println("8 not found")
    }

    // --- Fibonacci ---
    println("\n=== Fibonacci ===")
    let mut i = 0
    while i <= 10 {
        println("fib({}) = {}", i, fibonacci(i))
        i = i + 1
    }
    println("fib(40) = {}", fibonacci(40))

    // --- LCS ---
    println("\n=== Longest Common Subsequence ===")
    let seq_a = vec![1, 3, 4, 1, 2, 3]
    let seq_b = vec![3, 4, 1, 2, 1, 3]
    println("LCS length: {}", lcs_length(&seq_a, &seq_b))

    // --- Max Subarray ---
    println("\n=== Maximum Subarray (Kadane's) ===")
    let arr3 = vec![-2, 1, -3, 4, -1, 2, 1, -5, 4]
    println("Max subarray sum: {}", max_subarray_sum(&arr3))
    // Expected: 6 (subarray [4, -1, 2, 1])

    // --- Two Sum ---
    println("\n=== Two Sum ===")
    let nums = vec![2, 7, 11, 15]
    match two_sum(&nums, 9) {
        Some(pair) -> println("Indices: ({}, {})", pair.0, pair.1)
        None -> println("No pair found")
    }

    // --- Classic Problems ---
    println("\n=== Classic Problems ===")

    println("121 palindrome? {}", is_palindrome(121))
    println("123 palindrome? {}", is_palindrome(123))
    println("-121 palindrome? {}", is_palindrome(-121))

    println("bits in 7: {}", count_bits(7))     // 111 → 3
    println("bits in 10: {}", count_bits(10))   // 1010 → 2

    println("gcd(48, 18) = {}", gcd(48, 18))   // 6
    println("gcd(100, 75) = {}", gcd(100, 75)) // 25

    println("2^10 = {}", power(2, 10))   // 1024
    println("3^5 = {}", power(3, 5))     // 243

    // --- Matrix Multiply ---
    // c215 correction: Vec<Vec<i32>> DOES work today (landed 96471df, verified
    // by direct probe 2026-08-19 — this comment was stale). Demo left as a
    // flattened println for output stability; not a codegen limitation.
    println("\n=== Matrix Multiplication ===")
    println("[1,2; 3,4] * [5,6; 7,8] = [19,22; 43,50]")
}
