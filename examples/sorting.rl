// sorting.rl — Multiple sorting algorithms in MyLang
//
// This example implements five classic sorting algorithms side by side:
// bubble sort, selection sort, insertion sort, quicksort, and merge sort.
// Each algorithm sorts a Vec<i32> in ascending order. A common set of
// helper functions is used to verify correctness and display results.
//
// Algorithmic complexity summary:
//   Bubble sort      O(n^2)   stable, in-place
//   Selection sort   O(n^2)   unstable, in-place
//   Insertion sort   O(n^2)   stable, in-place, fast on nearly-sorted data
//   Quicksort        O(n log n) average, O(n^2) worst, unstable, in-place
//   Merge sort       O(n log n) always, stable, NOT in-place (uses extra memory)

// ---------------------------------------------------------------------------
// Helper functions
// ---------------------------------------------------------------------------

/// Swap two elements in a mutable vector by index.
fn swap(arr: &mut Vec<i32>, i: i32, j: i32) {
    let tmp = arr[i]
    arr[i] = arr[j]
    arr[j] = tmp
}

/// Return true if the vector is sorted in non-decreasing order.
fn is_sorted(arr: &Vec<i32>) -> bool {
    let mut i = 1
    while i < arr.len() {
        if arr[i] < arr[i - 1] {
            return false
        }
        i = i + 1
    }
    true
}

/// Print a vector with a label.
fn print_array(label: &str, arr: &Vec<i32>) {
    print("  {} [", label)
    let mut i = 0
    while i < arr.len() {
        if i > 0 {
            print(", ")
        }
        print("{}", arr[i])
        i = i + 1
    }
    println("]")
}

/// Create a fresh copy of the test data for each algorithm.
fn make_test_data() -> Vec<i32> {
    vec![64, 34, 25, 12, 22, 11, 90, 1, 55, 42, 77, 8, 33, 19, 67]
}

// ---------------------------------------------------------------------------
// 1. Bubble Sort
// ---------------------------------------------------------------------------
// Repeatedly walk through the list, swapping adjacent elements that are
// out of order. After each pass, the largest unsorted element "bubbles"
// to its final position. Stop early if no swaps occurred in a pass.

fn bubble_sort(arr: &mut Vec<i32>) {
    let n = arr.len()
    let mut i = 0
    while i < n {
        let mut swapped = false
        let mut j = 0
        while j < n - i - 1 {
            if arr[j] > arr[j + 1] {
                swap(arr, j, j + 1)
                swapped = true
            }
            j = j + 1
        }
        // Early termination: if nothing was swapped, the array is sorted
        if !swapped {
            return
        }
        i = i + 1
    }
}

// ---------------------------------------------------------------------------
// 2. Selection Sort
// ---------------------------------------------------------------------------
// Find the minimum element in the unsorted portion and swap it into the
// next position of the sorted portion. Simple but always O(n^2).

fn selection_sort(arr: &mut Vec<i32>) {
    let n = arr.len()
    let mut i = 0
    while i < n - 1 {
        let mut min_idx = i
        let mut j = i + 1
        while j < n {
            if arr[j] < arr[min_idx] {
                min_idx = j
            }
            j = j + 1
        }
        if min_idx != i {
            swap(arr, i, min_idx)
        }
        i = i + 1
    }
}

// ---------------------------------------------------------------------------
// 3. Insertion Sort
// ---------------------------------------------------------------------------
// Build the sorted array one element at a time by inserting each new
// element into its correct position among the already-sorted elements.
// Very efficient for small or nearly-sorted arrays.

fn insertion_sort(arr: &mut Vec<i32>) {
    let n = arr.len()
    let mut i = 1
    while i < n {
        let key = arr[i]
        let mut j = i - 1
        // Shift elements greater than key to the right
        while j >= 0 and arr[j] > key {
            arr[j + 1] = arr[j]
            j = j - 1
        }
        arr[j + 1] = key
        i = i + 1
    }
}

// ---------------------------------------------------------------------------
// 4. Quicksort
// ---------------------------------------------------------------------------
// Choose a pivot (last element), partition the array so that elements
// smaller than the pivot come before it and larger elements come after,
// then recursively sort each partition.

fn partition(arr: &mut Vec<i32>, low: i32, high: i32) -> i32 {
    let pivot = arr[high]
    let mut i = low - 1
    let mut j = low
    while j < high {
        if arr[j] <= pivot {
            i = i + 1
            swap(arr, i, j)
        }
        j = j + 1
    }
    swap(arr, i + 1, high)
    i + 1
}

fn quicksort_helper(arr: &mut Vec<i32>, low: i32, high: i32) {
    if low < high {
        let pivot_idx = partition(arr, low, high)
        quicksort_helper(arr, low, pivot_idx - 1)
        quicksort_helper(arr, pivot_idx + 1, high)
    }
}

fn quicksort(arr: &mut Vec<i32>) {
    let n = arr.len()
    if n > 1 {
        quicksort_helper(arr, 0, n - 1)
    }
}

// ---------------------------------------------------------------------------
// 5. Merge Sort
// ---------------------------------------------------------------------------
// Recursively split the array in half, sort each half, then merge the
// two sorted halves into a single sorted array. Always O(n log n) but
// requires O(n) extra space for the temporary merge buffer.

fn merge(arr: &mut Vec<i32>, left: i32, mid: i32, right: i32) {
    // Copy elements into temporary vectors
    let mut left_half: Vec<i32> = Vec::new()
    let mut right_half: Vec<i32> = Vec::new()

    let mut i = left
    while i <= mid {
        left_half.push(arr[i])
        i = i + 1
    }
    i = mid + 1
    while i <= right {
        right_half.push(arr[i])
        i = i + 1
    }

    // Merge the two halves back into arr[left..right]
    let mut li = 0
    let mut ri = 0
    let mut k = left

    while li < left_half.len() and ri < right_half.len() {
        if left_half[li] <= right_half[ri] {
            arr[k] = left_half[li]
            li = li + 1
        } else {
            arr[k] = right_half[ri]
            ri = ri + 1
        }
        k = k + 1
    }

    // Copy remaining elements from left half
    while li < left_half.len() {
        arr[k] = left_half[li]
        li = li + 1
        k = k + 1
    }

    // Copy remaining elements from right half
    while ri < right_half.len() {
        arr[k] = right_half[ri]
        ri = ri + 1
        k = k + 1
    }
}

fn merge_sort_helper(arr: &mut Vec<i32>, left: i32, right: i32) {
    if left < right {
        let mid = left + (right - left) / 2
        merge_sort_helper(arr, left, mid)
        merge_sort_helper(arr, mid + 1, right)
        merge(arr, left, mid, right)
    }
}

fn merge_sort(arr: &mut Vec<i32>) {
    let n = arr.len()
    if n > 1 {
        merge_sort_helper(arr, 0, n - 1)
    }
}

// ---------------------------------------------------------------------------
// Run and compare all algorithms
// ---------------------------------------------------------------------------

fn run_sort(name: &str, sort_fn: fn(&mut Vec<i32>)) {
    let mut data = make_test_data()
    print_array(format("{} before:", name), &data)
    sort_fn(&mut data)
    print_array(format("{} after: ", name), &data)
    if is_sorted(&data) {
        println("  {} PASSED (sorted correctly)", name)
    } else {
        println("  {} FAILED (not sorted!)", name)
    }
    println("")
}

fn main() {
    println("=== Sorting Algorithms in MyLang ===")
    println("")

    run_sort("Bubble sort   ", bubble_sort)
    run_sort("Selection sort", selection_sort)
    run_sort("Insertion sort", insertion_sort)
    run_sort("Quicksort     ", quicksort)
    run_sort("Merge sort    ", merge_sort)

    // Demonstrate sorting an already-sorted array (best case for some algorithms)
    println("--- Edge cases ---")
    let mut sorted = vec![1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    print_array("Already sorted:", &sorted)
    bubble_sort(&mut sorted)
    println("  Bubble sort on sorted data: is_sorted = {}", is_sorted(&sorted))

    // Single element
    let mut single = vec![42]
    bubble_sort(&mut single)
    println("  Single element: is_sorted = {}", is_sorted(&single))

    // Empty vector
    let mut empty: Vec<i32> = Vec::new()
    bubble_sort(&mut empty)
    println("  Empty vector:   is_sorted = {}", is_sorted(&empty))

    // Reverse-sorted (worst case for bubble/insertion sort)
    let mut reversed = vec![10, 9, 8, 7, 6, 5, 4, 3, 2, 1]
    print_array("Reverse sorted:", &reversed)
    quicksort(&mut reversed)
    print_array("After quicksort:", &reversed)

    println("\n=== All sorting demos complete ===")
}
