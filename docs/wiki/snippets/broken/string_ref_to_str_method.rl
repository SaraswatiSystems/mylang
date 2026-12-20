// Observed: prints 1, then 3. The method receives the String as a string of length 1; the free function is right.
struct Name {
    s: String,
}

impl Name {
    fn show(&self, t: &str) -> i32 {
        t.len()
    }
}

fn show_free(t: &str) -> i32 {
    t.len()
}

fn main() {
    let n = Name { s: "abc".to_string() }
    let owned = "xyz".to_string()
    println(n.show(&owned))
    println(show_free(&owned))
}
