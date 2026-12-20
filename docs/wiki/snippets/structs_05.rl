struct User {
    name: String,
    age: i32,
}

impl User {
    fn new(name: &str, age: i32) -> User {
        User { name: name.to_string(), age: age }
    }

    fn label(&self) -> String {
        format("{}:{}", self.name, self.age)
    }
}

fn main() {
    let u = User::new("amy", 4)
    println(u.name)
    println(u.name.len())
    println(u.label())
    let v = User { name: "bob".to_string(), age: 3 }
    println(v.name)
}
