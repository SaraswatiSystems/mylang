// Observed: prints 1, then the program crashes with a segmentation fault (exit status 139).
fn main() {
    println(1)
    import std.io
    println(2)
}
