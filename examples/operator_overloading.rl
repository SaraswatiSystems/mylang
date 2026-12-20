// Operator Overloading in MyLang
//
// Shows how to implement operator traits to enable
// custom types to work with standard operators like +, -, *, ==, <, etc.

// ── A 2D Vector Type ───────────────────────────────────────

struct Vec2 {
    x: f64
    y: f64
}

impl Vec2 {
    fn new(x: f64, y: f64) -> Vec2 {
        Vec2 { x: x, y: y }
    }

    fn magnitude(&self) -> f64 {
        (self.x * self.x + self.y * self.y).sqrt()
    }

    fn dot(&self, other: &Vec2) -> f64 {
        self.x * other.x + self.y * other.y
    }

    fn to_string(&self) -> String {
        format("({}, {})", self.x, self.y)
    }
}

// ── Add: Vec2 + Vec2 ───────────────────────────────────────

trait Add {
    fn add(self, rhs: Self) -> Self
}

impl Add for Vec2 {
    fn add(self, rhs: Vec2) -> Vec2 {
        Vec2::new(self.x + rhs.x, self.y + rhs.y)
    }
}

// ── Sub: Vec2 - Vec2 ───────────────────────────────────────

trait Sub {
    fn sub(self, rhs: Self) -> Self
}

impl Sub for Vec2 {
    fn sub(self, rhs: Vec2) -> Vec2 {
        Vec2::new(self.x - rhs.x, self.y - rhs.y)
    }
}

// ── Neg: -Vec2 ─────────────────────────────────────────────

trait Neg {
    fn neg(self) -> Self
}

impl Neg for Vec2 {
    fn neg(self) -> Vec2 {
        Vec2::new(-self.x, -self.y)
    }
}

// ── Mul: Vec2 * f64 (scalar multiplication) ────────────────

// Note: Mul with a different RHS type would require generics
// For now, we demonstrate with a method
impl Vec2 {
    fn scale(&self, factor: f64) -> Vec2 {
        Vec2::new(self.x * factor, self.y * factor)
    }
}

// ── PartialEq: Vec2 == Vec2 ────────────────────────────────

trait PartialEq {
    fn eq(&self, other: &Self) -> bool
    fn ne(&self, other: &Self) -> bool
}

impl PartialEq for Vec2 {
    fn eq(&self, other: &Vec2) -> bool {
        self.x == other.x and self.y == other.y
    }

    fn ne(&self, other: &Vec2) -> bool {
        !self.eq(other)
    }
}

// ── A Complex Number Type ──────────────────────────────────

struct Complex {
    real: f64
    imag: f64
}

impl Complex {
    fn new(real: f64, imag: f64) -> Complex {
        Complex { real: real, imag: imag }
    }

    fn magnitude(&self) -> f64 {
        (self.real * self.real + self.imag * self.imag).sqrt()
    }

    fn conjugate(&self) -> Complex {
        Complex::new(self.real, -self.imag)
    }

    fn to_string(&self) -> String {
        if self.imag >= 0.0 {
            format("{}+{}i", self.real, self.imag)
        } else {
            format("{}{}i", self.real, self.imag)
        }
    }
}

impl Add for Complex {
    fn add(self, rhs: Complex) -> Complex {
        Complex::new(self.real + rhs.real, self.imag + rhs.imag)
    }
}

impl Sub for Complex {
    fn sub(self, rhs: Complex) -> Complex {
        Complex::new(self.real - rhs.real, self.imag - rhs.imag)
    }
}

impl Neg for Complex {
    fn neg(self) -> Complex {
        Complex::new(-self.real, -self.imag)
    }
}

// Complex multiplication: (a+bi)(c+di) = (ac-bd) + (ad+bc)i
impl Complex {
    fn mul(&self, other: &Complex) -> Complex {
        Complex::new(
            self.real * other.real - self.imag * other.imag,
            self.real * other.imag + self.imag * other.real
        )
    }
}

impl PartialEq for Complex {
    fn eq(&self, other: &Complex) -> bool {
        self.real == other.real and self.imag == other.imag
    }

    fn ne(&self, other: &Complex) -> bool {
        !self.eq(other)
    }
}

// ── A Matrix2x2 Type ───────────────────────────────────────

struct Matrix2x2 {
    a: f64
    b: f64
    c: f64
    d: f64
}

impl Matrix2x2 {
    fn new(a: f64, b: f64, c: f64, d: f64) -> Matrix2x2 {
        Matrix2x2 { a: a, b: b, c: c, d: d }
    }

    fn identity() -> Matrix2x2 {
        Matrix2x2::new(1.0, 0.0, 0.0, 1.0)
    }

    fn determinant(&self) -> f64 {
        self.a * self.d - self.b * self.c
    }

    fn transpose(&self) -> Matrix2x2 {
        Matrix2x2::new(self.a, self.c, self.b, self.d)
    }

    fn to_string(&self) -> String {
        format("[{} {}; {} {}]", self.a, self.b, self.c, self.d)
    }
}

impl Add for Matrix2x2 {
    fn add(self, rhs: Matrix2x2) -> Matrix2x2 {
        Matrix2x2::new(
            self.a + rhs.a, self.b + rhs.b,
            self.c + rhs.c, self.d + rhs.d
        )
    }
}

// Matrix multiplication
impl Matrix2x2 {
    fn mul(&self, other: &Matrix2x2) -> Matrix2x2 {
        Matrix2x2::new(
            self.a * other.a + self.b * other.c,
            self.a * other.b + self.b * other.d,
            self.c * other.a + self.d * other.c,
            self.c * other.b + self.d * other.d
        )
    }
}

// ── Ordering and Comparison ────────────────────────────────

// A wrapper type that implements comparison operators
struct Score {
    value: i32
    name: String
}

impl Score {
    fn new(name: &str, value: i32) -> Score {
        Score { value: value, name: String.from(name) }
    }
}

trait PartialOrd {
    fn lt(&self, other: &Self) -> bool
    fn le(&self, other: &Self) -> bool
    fn gt(&self, other: &Self) -> bool
    fn ge(&self, other: &Self) -> bool
}

impl PartialOrd for Score {
    fn lt(&self, other: &Score) -> bool {
        self.value < other.value
    }

    fn le(&self, other: &Score) -> bool {
        self.value <= other.value
    }

    fn gt(&self, other: &Score) -> bool {
        self.value > other.value
    }

    fn ge(&self, other: &Score) -> bool {
        self.value >= other.value
    }
}

impl PartialEq for Score {
    fn eq(&self, other: &Score) -> bool {
        self.value == other.value
    }

    fn ne(&self, other: &Score) -> bool {
        self.value != other.value
    }
}

// ── Main: Demonstrate All Overloaded Operators ─────────────

fn main() {
    // --- Vec2 operations ---
    println("=== 2D Vectors ===")
    let a = Vec2::new(3.0, 4.0)
    let b = Vec2::new(1.0, 2.0)

    let sum = a.add(b)
    println("a + b = {}", sum.to_string())

    let diff = a.sub(b)
    println("a - b = {}", diff.to_string())

    let neg_a = a.neg()
    println("-a = {}", neg_a.to_string())

    let scaled = a.scale(2.0)
    println("a * 2 = {}", scaled.to_string())

    println("magnitude of a = {}", a.magnitude())
    println("a dot b = {}", a.dot(&b))

    let c = Vec2::new(3.0, 4.0)
    println("a == c? {}", a.eq(&c))
    println("a == b? {}", a.eq(&b))

    // --- Complex numbers ---
    println("\n=== Complex Numbers ===")
    let z1 = Complex::new(3.0, 4.0)
    let z2 = Complex::new(1.0, -2.0)

    println("z1 = {}", z1.to_string())
    println("z2 = {}", z2.to_string())

    let z_sum = z1.add(z2)
    println("z1 + z2 = {}", z_sum.to_string())

    let z_diff = z1.sub(z2)
    println("z1 - z2 = {}", z_diff.to_string())

    let z_prod = z1.mul(&z2)
    println("z1 * z2 = {}", z_prod.to_string())

    let z_conj = z1.conjugate()
    println("conj(z1) = {}", z_conj.to_string())

    println("|z1| = {}", z1.magnitude())

    // --- Matrix operations ---
    println("\n=== 2x2 Matrices ===")
    let m1 = Matrix2x2::new(1.0, 2.0, 3.0, 4.0)
    let m2 = Matrix2x2::new(5.0, 6.0, 7.0, 8.0)

    println("m1 = {}", m1.to_string())
    println("m2 = {}", m2.to_string())

    let m_sum = m1.add(m2)
    println("m1 + m2 = {}", m_sum.to_string())

    let m_prod = m1.mul(&m2)
    println("m1 * m2 = {}", m_prod.to_string())

    println("det(m1) = {}", m1.determinant())

    let m_t = m1.transpose()
    println("transpose(m1) = {}", m_t.to_string())

    let id = Matrix2x2::identity()
    let m_id = m1.mul(&id)
    println("m1 * I = {}", m_id.to_string())

    // --- Score comparison ---
    println("\n=== Score Comparison ===")
    let s1 = Score::new("Alice", 95)
    let s2 = Score::new("Bob", 87)
    let s3 = Score::new("Charlie", 95)

    println("Alice({}) < Bob({})? {}", s1.value, s2.value, s1.lt(&s2))
    println("Alice({}) > Bob({})? {}", s1.value, s2.value, s1.gt(&s2))
    println("Alice({}) == Charlie({})? {}", s1.value, s3.value, s1.eq(&s3))
    println("Alice({}) >= Bob({})? {}", s1.value, s2.value, s1.ge(&s2))
}
