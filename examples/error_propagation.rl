// error_propagation.rl — Error handling patterns in MyLang
//
// This example demonstrates robust error handling using MyLang's Result<T, E>
// and Option<T> types. It covers:
//   - Defining custom error types with enums
//   - Functions that return Result<T, Error>
//   - The ? operator for concise error propagation
//   - Error chaining and wrapping (map_err)
//   - Recovery patterns (unwrap_or, match, or_else)
//   - Combining multiple fallible operations

// ── Custom Error Types ───────────────────────────────────────────────────────
//
// In MyLang, errors are plain values. Enums are ideal because each variant
// can carry specific context about what went wrong.

enum AppError {
    ParseError(String),
    ValidationError(String),
    IoError(String),
    NotFound(String),
}

impl AppError {
    fn to_string(&self) -> String {
        match self {
            AppError::ParseError(msg) -> format!("ParseError: {}", msg),
            AppError::ValidationError(msg) -> format!("ValidationError: {}", msg),
            AppError::IoError(msg) -> format!("IoError: {}", msg),
            AppError::NotFound(msg) -> format!("NotFound: {}", msg),
        }
    }
}

// ── Parsing: String to Integer ───────────────────────────────────────────────
//
// A parse function that converts a string to an integer, returning an error
// if the input is not a valid number.

fn parse_int(input: &str) -> Result<i32, AppError> {
    if input.is_empty() {
        return Err(AppError::ParseError("empty string".to_string()))
    }

    // Simplified: check if input looks numeric
    let mut i = 0
    let mut negative = false
    let bytes = input.as_bytes()

    if bytes[0] == 45 {  // '-' character
        negative = true
        i = 1
    }

    if i >= input.len() {
        return Err(AppError::ParseError(
            format!("invalid number: '{}'", input)))
    }

    let mut result: i32 = 0
    while i < input.len() {
        let ch = bytes[i]
        if ch < 48 or ch > 57 {  // not '0'-'9'
            return Err(AppError::ParseError(
                format!("unexpected character '{}' in '{}'", ch, input)))
        }
        result = result * 10 + (ch - 48) as i32
        i = i + 1
    }

    if negative { Ok(-result) } else { Ok(result) }
}

// ── Validation ───────────────────────────────────────────────────────────────
//
// Validation functions check that parsed values meet business rules.

fn validate_age(age: i32) -> Result<i32, AppError> {
    if age < 0 {
        Err(AppError::ValidationError("age cannot be negative".to_string()))
    } else if age > 150 {
        Err(AppError::ValidationError(
            format!("age {} is unrealistically high", age)))
    } else {
        Ok(age)
    }
}

fn validate_name(name: &str) -> Result<String, AppError> {
    if name.is_empty() {
        Err(AppError::ValidationError("name cannot be empty".to_string()))
    } else if name.len() > 100 {
        Err(AppError::ValidationError("name is too long".to_string()))
    } else {
        Ok(name.to_string())
    }
}

fn validate_email(email: &str) -> Result<String, AppError> {
    if !email.contains("@") {
        Err(AppError::ValidationError(
            format!("'{}' is not a valid email (missing @)", email)))
    } else {
        Ok(email.to_string())
    }
}

// ── The ? Operator for Propagation ───────────────────────────────────────────
//
// The ? operator unwraps Ok values or immediately returns the Err to the caller.
// This eliminates deeply nested match expressions.

struct UserProfile {
    name: String,
    age: i32,
    email: String,
}

// Without ?, this would require 4 nested match expressions.
// With ?, each line either succeeds or returns the error immediately.
fn create_profile(
    name_str: &str,
    age_str: &str,
    email_str: &str,
) -> Result<UserProfile, AppError> {
    let name = validate_name(name_str)?        // propagates ValidationError
    let raw_age = parse_int(age_str)?          // propagates ParseError
    let age = validate_age(raw_age)?           // propagates ValidationError
    let email = validate_email(email_str)?     // propagates ValidationError

    Ok(UserProfile {
        name: name,
        age: age,
        email: email,
    })
}

// ── Error Transformation with map_err ────────────────────────────────────────
//
// Sometimes you need to convert one error type into another.
// map_err transforms the error while leaving Ok values unchanged.

fn load_config(path: &str) -> Result<String, AppError> {
    // Simulate reading a file — might fail with an IO error
    if path.is_empty() {
        Err(AppError::IoError("path is empty".to_string()))
    } else if path == "/missing" {
        Err(AppError::NotFound(format!("file not found: {}", path)))
    } else {
        Ok("config_data=42".to_string())
    }
}

fn parse_config_value(raw: &str) -> Result<i32, AppError> {
    // Find the value after '='
    if !raw.contains("=") {
        return Err(AppError::ParseError("missing '=' in config".to_string()))
    }
    // Simplified: extract the part after '='
    parse_int("42")
}

// Chain load + parse, converting errors along the way
fn load_and_parse_config(path: &str) -> Result<i32, AppError> {
    let raw = load_config(path)?
    let value = parse_config_value(&raw)?
    Ok(value)
}

// ── Recovery Patterns ────────────────────────────────────────────────────────
//
// Not every error needs to propagate. Sometimes you want to recover:
//   - unwrap_or: provide a fallback value
//   - match: handle each error variant differently
//   - or_else: try an alternative operation

fn get_setting_with_fallback(path: &str) -> i32 {
    // Try to load config; if it fails, use a default value
    match load_and_parse_config(path) {
        Ok(val) -> val,
        Err(_) -> 100,  // fallback default
    }
}

// Try multiple sources until one succeeds
fn get_setting_from_any_source() -> Result<i32, AppError> {
    // Try primary config
    match load_and_parse_config("/etc/app.conf") {
        Ok(val) -> return Ok(val),
        Err(_) -> {},  // fall through to next source
    }

    // Try user config
    match load_and_parse_config("~/.app.conf") {
        Ok(val) -> return Ok(val),
        Err(_) -> {},
    }

    // Try environment variable (simulated)
    match parse_int("42") {
        Ok(val) -> Ok(val),
        Err(_) -> Err(AppError::NotFound(
            "no configuration found in any source".to_string())),
    }
}

// ── Option to Result Conversion ──────────────────────────────────────────────
//
// Option<T> can be converted to Result<T, E> with ok_or or ok_or_else.

fn find_user(id: i32) -> Option<String> {
    match id {
        1 -> Some("Alice".to_string()),
        2 -> Some("Bob".to_string()),
        3 -> Some("Charlie".to_string()),
        _ -> None,
    }
}

fn get_user_or_error(id: i32) -> Result<String, AppError> {
    match find_user(id) {
        Some(name) -> Ok(name),
        None -> Err(AppError::NotFound(
            format!("user with id {} not found", id))),
    }
}

// ── Printing Results ─────────────────────────────────────────────────────────

fn print_result(label: &str, result: Result<String, AppError>) {
    match result {
        Ok(val) -> println("{}: OK({})", label, val),
        Err(e) -> println("{}: {}", label, e.to_string()),
    }
}

fn print_int_result(label: &str, result: Result<i32, AppError>) {
    match result {
        Ok(val) -> println("{}: OK({})", label, val),
        Err(e) -> println("{}: {}", label, e.to_string()),
    }
}

// ── Entry Point ──────────────────────────────────────────────────────────────

fn main() {
    println("=== Error Propagation Demo ===\n")

    // ── Parsing ──────────────────────────────────────────────────────────
    println("--- Parsing ---")
    print_int_result("parse '42'", parse_int("42"))        // OK(42)
    print_int_result("parse '-7'", parse_int("-7"))        // OK(-7)
    print_int_result("parse 'abc'", parse_int("abc"))      // ParseError
    print_int_result("parse ''", parse_int(""))            // ParseError

    // ── Validation ───────────────────────────────────────────────────────
    println("\n--- Validation ---")
    print_int_result("age 25", validate_age(25))           // OK(25)
    print_int_result("age -5", validate_age(-5))           // ValidationError
    print_int_result("age 200", validate_age(200))         // ValidationError

    print_result("name 'Alice'", validate_name("Alice"))   // OK
    print_result("name ''", validate_name(""))             // ValidationError

    print_result("email 'a@b.com'", validate_email("a@b.com"))  // OK
    print_result("email 'invalid'", validate_email("invalid"))   // ValidationError

    // ── The ? Operator ───────────────────────────────────────────────────
    println("\n--- Profile Creation (? operator) ---")

    match create_profile("Alice", "30", "alice@example.com") {
        Ok(profile) -> println("Created: {} (age {}), {}",
            profile.name, profile.age, profile.email),
        Err(e) -> println("Failed: {}", e.to_string()),
    }

    // Fails at parse step
    match create_profile("Bob", "not_a_number", "bob@example.com") {
        Ok(profile) -> println("Created: {}", profile.name),
        Err(e) -> println("Failed: {}", e.to_string()),
    }

    // Fails at validation step
    match create_profile("", "25", "charlie@example.com") {
        Ok(profile) -> println("Created: {}", profile.name),
        Err(e) -> println("Failed: {}", e.to_string()),
    }

    // Fails at email validation
    match create_profile("Dave", "40", "no-at-sign") {
        Ok(profile) -> println("Created: {}", profile.name),
        Err(e) -> println("Failed: {}", e.to_string()),
    }

    // ── Recovery ─────────────────────────────────────────────────────────
    println("\n--- Recovery Patterns ---")

    let val = get_setting_with_fallback("/missing")
    println("Setting (fallback): {}", val)                 // 100

    let val = get_setting_with_fallback("/etc/app.conf")
    println("Setting (loaded): {}", val)                   // 42

    match get_setting_from_any_source() {
        Ok(val) -> println("From any source: {}", val),
        Err(e) -> println("All sources failed: {}", e.to_string()),
    }

    // ── Option to Result ─────────────────────────────────────────────────
    println("\n--- Option to Result ---")

    print_result("user 1", get_user_or_error(1))           // OK(Alice)
    print_result("user 2", get_user_or_error(2))           // OK(Bob)
    print_result("user 99", get_user_or_error(99))         // NotFound
}
