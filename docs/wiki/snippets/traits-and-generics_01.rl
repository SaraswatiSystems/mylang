trait Speak {
    fn say(&self) -> i32
    fn twice(&self) -> i32 {
        self.say() * 2
    }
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
    fn twice(&self) -> i32 {
        -1
    }
}

fn main() {
    let d = Dog { age: 4 }
    let c = Cat { age: 1 }
    println(d.say())
    println(d.twice())
    println(c.say())
    println(c.twice())
}
