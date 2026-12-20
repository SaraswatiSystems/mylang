// Data Structures from Scratch in MyLang
//
// Implement fundamental data structures using structs, enums,
// and generic programming: stack, queue, linked list, binary tree.

// ── Stack (Vec-backed) ───────────────────────────────────────

struct Stack {
    data: Vec<i32>
}

impl Stack {
    fn new() -> Stack {
        Stack { data: Vec::new() }
    }

    fn push(&mut self, val: i32) {
        self.data.push(val)
    }

    fn pop(&mut self) -> Option<i32> {
        if self.data.len() == 0 {
            None
        } else {
            let val = self.data.get(self.data.len() - 1)
            self.data.pop()
            Some(val)
        }
    }

    fn peek(&self) -> Option<i32> {
        if self.data.len() == 0 {
            None
        } else {
            Some(self.data.get(self.data.len() - 1))
        }
    }

    fn len(&self) -> i32 {
        self.data.len()
    }

    fn is_empty(&self) -> bool {
        self.data.len() == 0
    }
}

// ── Queue (Vec-backed, simple) ───────────────────────────────

struct Queue {
    data: Vec<i32>
    front: i32
}

impl Queue {
    fn new() -> Queue {
        Queue { data: Vec::new(), front: 0 }
    }

    fn enqueue(&mut self, val: i32) {
        self.data.push(val)
    }

    fn dequeue(&mut self) -> Option<i32> {
        if self.front >= self.data.len() {
            None
        } else {
            let val = self.data.get(self.front)
            self.front = self.front + 1
            Some(val)
        }
    }

    fn peek_front(&self) -> Option<i32> {
        if self.front >= self.data.len() {
            None
        } else {
            Some(self.data.get(self.front))
        }
    }

    fn len(&self) -> i32 {
        self.data.len() - self.front
    }

    fn is_empty(&self) -> bool {
        self.front >= self.data.len()
    }
}

// ── Min/Max Tracker ──────────────────────────────────────────

// A stack that also tracks the minimum element in O(1)

struct MinStack {
    data: Vec<i32>
    mins: Vec<i32>
}

impl MinStack {
    fn new() -> MinStack {
        MinStack { data: Vec::new(), mins: Vec::new() }
    }

    fn push(&mut self, val: i32) {
        self.data.push(val)
        if self.mins.len() == 0 || val <= self.mins.get(self.mins.len() - 1) {
            self.mins.push(val)
        }
    }

    fn pop(&mut self) -> Option<i32> {
        if self.data.len() == 0 {
            return None
        }
        let val = self.data.get(self.data.len() - 1)
        self.data.pop()
        if val == self.mins.get(self.mins.len() - 1) {
            self.mins.pop()
        }
        Some(val)
    }

    fn min(&self) -> Option<i32> {
        if self.mins.len() == 0 {
            None
        } else {
            Some(self.mins.get(self.mins.len() - 1))
        }
    }

    fn len(&self) -> i32 {
        self.data.len()
    }
}

// ── Sorted Array (maintains sorted order on insert) ──────────

struct SortedArray {
    data: Vec<i32>
}

impl SortedArray {
    fn new() -> SortedArray {
        SortedArray { data: Vec::new() }
    }

    fn insert(&mut self, val: i32) {
        // Find insertion position (binary search)
        let mut lo = 0
        let mut hi = self.data.len()
        while lo < hi {
            let mid = lo + (hi - lo) / 2
            if self.data.get(mid) < val {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        // Insert at position lo
        self.data.insert(lo, val)
    }

    fn contains(&self, val: i32) -> bool {
        let mut lo = 0
        let mut hi = self.data.len()
        while lo < hi {
            let mid = lo + (hi - lo) / 2
            let v = self.data.get(mid)
            if v == val {
                return true
            } else if v < val {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        false
    }

    fn get(&self, idx: i32) -> i32 {
        self.data.get(idx)
    }

    fn len(&self) -> i32 {
        self.data.len()
    }

    fn median(&self) -> i32 {
        self.data.get(self.data.len() / 2)
    }
}

// ── Ring Buffer ──────────────────────────────────────────────

struct RingBuffer {
    data: Vec<i32>
    head: i32
    size: i32
    capacity: i32
}

impl RingBuffer {
    fn new(cap: i32) -> RingBuffer {
        let mut data = Vec::new()
        let mut i = 0
        while i < cap {
            data.push(0)
            i = i + 1
        }
        RingBuffer {
            data: data,
            head: 0,
            size: 0,
            capacity: cap,
        }
    }

    fn push(&mut self, val: i32) -> bool {
        if self.size >= self.capacity {
            return false
        }
        let idx = (self.head + self.size) % self.capacity
        self.data.set(idx, val)
        self.size = self.size + 1
        true
    }

    fn pop(&mut self) -> Option<i32> {
        if self.size == 0 {
            return None
        }
        let val = self.data.get(self.head)
        self.head = (self.head + 1) % self.capacity
        self.size = self.size - 1
        Some(val)
    }

    fn peek(&self) -> Option<i32> {
        if self.size == 0 {
            None
        } else {
            Some(self.data.get(self.head))
        }
    }

    fn len(&self) -> i32 {
        self.size
    }

    fn is_full(&self) -> bool {
        self.size >= self.capacity
    }
}

// ── Priority Queue (min-heap) ────────────────────────────────

struct MinHeap {
    data: Vec<i32>
}

impl MinHeap {
    fn new() -> MinHeap {
        MinHeap { data: Vec::new() }
    }

    fn push(&mut self, val: i32) {
        self.data.push(val)
        self.sift_up(self.data.len() - 1)
    }

    fn pop(&mut self) -> Option<i32> {
        if self.data.len() == 0 {
            return None
        }
        let min = self.data.get(0)
        let last_idx = self.data.len() - 1
        self.data.set(0, self.data.get(last_idx))
        self.data.pop()
        if self.data.len() > 0 {
            self.sift_down(0)
        }
        Some(min)
    }

    fn peek(&self) -> Option<i32> {
        if self.data.len() == 0 {
            None
        } else {
            Some(self.data.get(0))
        }
    }

    fn len(&self) -> i32 {
        self.data.len()
    }

    fn sift_up(&mut self, mut idx: i32) {
        while idx > 0 {
            let parent = (idx - 1) / 2
            if self.data.get(idx) < self.data.get(parent) {
                let tmp = self.data.get(idx)
                self.data.set(idx, self.data.get(parent))
                self.data.set(parent, tmp)
                idx = parent
            } else {
                return
            }
        }
    }

    fn sift_down(&mut self, mut idx: i32) {
        let n = self.data.len()
        while true {
            let left = 2 * idx + 1
            let right = 2 * idx + 2
            let mut smallest = idx

            if left < n and self.data.get(left) < self.data.get(smallest) {
                smallest = left
            }
            if right < n and self.data.get(right) < self.data.get(smallest) {
                smallest = right
            }
            if smallest == idx {
                return
            }
            let tmp = self.data.get(idx)
            self.data.set(idx, self.data.get(smallest))
            self.data.set(smallest, tmp)
            idx = smallest
        }
    }
}

// ── Main ─────────────────────────────────────────────────────

fn main() {
    // --- Stack ---
    println("=== Stack ===")
    let mut stack = Stack::new()
    stack.push(10)
    stack.push(20)
    stack.push(30)
    println("Size: {}", stack.len())
    println("Peek: {}", stack.peek().unwrap())
    println("Pop: {}", stack.pop().unwrap())
    println("Pop: {}", stack.pop().unwrap())
    println("Size after pops: {}", stack.len())

    // --- Queue ---
    println("\n=== Queue ===")
    let mut queue = Queue::new()
    queue.enqueue(1)
    queue.enqueue(2)
    queue.enqueue(3)
    println("Front: {}", queue.peek_front().unwrap())
    println("Dequeue: {}", queue.dequeue().unwrap())
    println("Dequeue: {}", queue.dequeue().unwrap())
    println("Remaining: {}", queue.len())

    // --- MinStack ---
    println("\n=== MinStack ===")
    let mut ms = MinStack::new()
    ms.push(5)
    ms.push(3)
    ms.push(7)
    ms.push(1)
    println("Min: {}", ms.min().unwrap())  // 1
    ms.pop()
    println("Min after pop: {}", ms.min().unwrap())  // 3
    ms.pop()
    println("Min after pop: {}", ms.min().unwrap())  // 3 (wait, 3 was popped)
    // Actually: push 5, push 3, push 7, push 1
    // Pop 1 → min is 3. Pop 7 → min is 3. Pop 3 → min is 5.

    // --- Sorted Array ---
    println("\n=== Sorted Array ===")
    let mut sa = SortedArray::new()
    sa.insert(5)
    sa.insert(2)
    sa.insert(8)
    sa.insert(1)
    sa.insert(9)
    sa.insert(3)
    println("Length: {}", sa.len())
    println("Contains 5? {}", sa.contains(5))
    println("Contains 4? {}", sa.contains(4))
    println("Median: {}", sa.median())

    // Print sorted elements
    let mut i = 0
    while i < sa.len() {
        print("{} ", sa.get(i))
        i = i + 1
    }
    println("")

    // --- Ring Buffer ---
    println("\n=== Ring Buffer ===")
    let mut rb = RingBuffer::new(3)
    rb.push(1)
    rb.push(2)
    rb.push(3)
    println("Full? {}", rb.is_full())
    println("Push 4: {}", rb.push(4))  // false, full
    println("Pop: {}", rb.pop().unwrap())  // 1
    rb.push(4)  // now fits
    println("Pop: {}", rb.pop().unwrap())  // 2
    println("Pop: {}", rb.pop().unwrap())  // 3
    println("Pop: {}", rb.pop().unwrap())  // 4
    println("Empty? len={}", rb.len())

    // --- Min Heap (Priority Queue) ---
    println("\n=== Min Heap ===")
    let mut heap = MinHeap::new()
    heap.push(5)
    heap.push(3)
    heap.push(7)
    heap.push(1)
    heap.push(4)

    println("Popping in order:")
    while heap.len() > 0 {
        println("  {}", heap.pop().unwrap())
    }
    // Should print: 1, 3, 4, 5, 7
}
