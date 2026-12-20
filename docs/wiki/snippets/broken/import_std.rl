// Observed: the import line is accepted and ignored. Prints 6, but nothing from std is available.
import std.collections.HashMap

fn double(x: i32) -> i32 {
    x * 2
}

fn main() {
    println(double(3))
}
