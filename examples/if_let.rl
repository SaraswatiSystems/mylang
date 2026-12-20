// if-let and while-let patterns

fn find_first_positive(values: Vec<i32>) -> Option<i32> {
    for v in values {
        if v > 0 {
            return Some(v)
        }
    }
    None
}

fn demo_if_let() {
    let value: Option<i32> = Some(42)

    if let Some(x) = value {
        println("Found value")
    } else {
        println("No value")
    }

    // Nested if-let
    let result: Result<i32, String> = Ok(100)
    if let Ok(n) = result {
        println("Success")
    } else if let Err(msg) = result {
        println("Failed")
    }
}

fn demo_while_let() {
    let mut stack = vec![1, 2, 3, 4, 5]

    while let Some(top) = stack.pop() {
        println(top)
    }
}

fn main() {
    demo_if_let()
    demo_while_let()
}
