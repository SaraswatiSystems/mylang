// Error handling with Result and Option

fn divide(a: f64, b: f64) -> Result<f64, String> {
    if b == 0.0 {
        Err("division by zero")
    } else {
        Ok(a / b)
    }
}

fn safe_sqrt(x: f64) -> Option<f64> {
    if x < 0.0 {
        None
    } else {
        Some(x)
    }
}

fn chain_operations() -> Result<f64, String> {
    let a = divide(10.0, 2.0)?
    let b = divide(a, 3.0)?
    Ok(a + b)
}

fn demo_option() {
    let val = safe_sqrt(16.0)

    if let Some(result) = val {
        println("Got a result")
    }

    // Match on Option
    match val {
        Some(x) -> println("Some value")
        None -> println("No value")
    }
}

fn main() {
    let result = chain_operations()
    match result {
        Ok(value) -> println("Success")
        Err(msg) -> println(msg)
    }

    demo_option()
}
