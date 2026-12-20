// Observed: prints 13, 21, then 0. Calling through a dyn parameter returns 0; the expected last line is 13.
trait Speak {
    fn say(&self) -> i32
}

struct Dog {
    age: i32,
}

struct Cat {
    age: i32,
}

impl Speak for Dog {
    fn say(&self) -> i32 {
        9 + self.age
    }
}

impl Speak for Cat {
    fn say(&self) -> i32 {
        20 + self.age
    }
}

fn go(s: &dyn Speak) -> i32 {
    s.say()
}

fn main() {
    let a: &dyn Speak = Dog { age: 4 }
    let b: &dyn Speak = Cat { age: 1 }
    println(a.say())
    println(b.say())
    println(go(a))
}
