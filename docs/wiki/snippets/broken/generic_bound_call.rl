// Observed: prints 0 and 0. The expected output is 13 and 21.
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

fn show<T: Speak>(t: T) -> i32 {
    t.say()
}

fn main() {
    println(show(Dog { age: 4 }))
    println(show(Cat { age: 1 }))
}
