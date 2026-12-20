// Borrow checking demonstration
// MyLang tracks immutable and mutable borrows to prevent data races

fn basic_borrows() {
    // Multiple immutable borrows are OK
    let x = 42
    let a = &x
    let b = &x
    println("borrowed x twice")
}

fn mutable_borrow() {
    // Mutable borrow requires mut variable
    let mut counter = 0
    let r = &mut counter
    // *r = *r + 1  // would modify through reference
}

fn borrow_rules() {
    // Can't borrow as mutable while immutable borrow exists
    // let mut x = 10
    // let r1 = &x       // immutable borrow
    // let r2 = &mut x   // ERROR: can't borrow as mutable

    // Can't assign while borrowed
    // let mut y = 20
    // let r = &y
    // y = 30  // ERROR: can't assign while borrowed

    // This is fine — sequential, non-overlapping borrows
    let mut z = 5
    let a = z + 1   // read, no borrow held
    z = 10           // assignment OK
}

fn main() {
    basic_borrows()
    mutable_borrow()
    borrow_rules()
}
