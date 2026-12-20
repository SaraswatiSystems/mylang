// Observed: prints 1 and 1. A value that fits no arm runs the last arm; the second line should not print 1.
enum E {
    A,
    B,
}

fn f(e: E) -> i32 {
    match e {
        E::A -> 1,
    }
}

fn main() {
    println(f(E::A))
    println(f(E::B))
}
