// fibonacci.rl — Recursive and iterative Fibonacci

fn fib_recursive(n: i32) -> i32 {
    if n <= 1 {
        n
    } else {
        fib_recursive(n - 1) + fib_recursive(n - 2)
    }
}

fn fib_iterative(n: i32) -> i32 {
    let mut a = 0
    let mut b = 1
    let mut i = 0
    while i < n {
        let tmp = b
        b = a + b
        a = tmp
        i = i + 1
    }
    a
}

fn main() {
    let mut i = 0
    while i < 10 {
        println(fib_iterative(i))
        i = i + 1
    }
}
