// associated_types.rl — Associated types and type projections in MyLang
//
// Associated types bind a type to a trait, allowing trait methods to refer
// to a related type without making it a generic parameter.
//
// NOTE: Full associated type resolution (T::Item projection) is planned
// for Phase 8c. This file documents the syntax and intent; the compiler
// currently parses associated type declarations and stores them, but
// does not yet resolve T::Item projections at use sites.

// ── Declaring Associated Types in Traits ───────────────────────────────────

// A trait with an associated type
trait Container {
    type Item
    fn get(&self, index: u64) -> Self::Item
    fn len(&self) -> u64
    fn is_empty(&self) -> bool {
        self.len() == 0
    }
}

// The Iterator trait uses an associated type for the element type
trait MyIterator {
    type Item
    fn next(&mut self) -> Option<Self::Item>
    fn count(&mut self) -> u64 {
        let mut n = 0
        // loop calling self.next() until None
        n
    }
}

// ── Implementing Traits with Associated Types ──────────────────────────────

struct IntList {
    data: Vec<i32>,
}

impl Container for IntList {
    type Item = i32
    fn get(&self, index: u64) -> i32 {
        self.data.get(index)
    }
    fn len(&self) -> u64 {
        self.data.len()
    }
}

struct StringList {
    data: Vec<i32>,  // simplified
}

impl Container for StringList {
    type Item = i32
    fn get(&self, index: u64) -> i32 {
        self.data.get(index)
    }
    fn len(&self) -> u64 {
        self.data.len()
    }
}

// ── Trait with Associated Type and Bounds ─────────────────────────────────

trait Mappable {
    type Input
    type Output
    fn map_item(item: Self::Input) -> Self::Output
}

// ── Associated Constants ───────────────────────────────────────────────────

// Traits can also have associated constants
trait Dimensions {
    type Scalar
    fn width(&self) -> i32
    fn height(&self) -> i32
    fn area(&self) -> i32 {
        self.width() * self.height()
    }
}

struct Screen {
    w: i32,
    h: i32,
}

impl Dimensions for Screen {
    type Scalar = i32
    fn width(&self) -> i32 { self.w }
    fn height(&self) -> i32 { self.h }
}

// ── Iterator Pattern ───────────────────────────────────────────────────────
//
// The standard Iterator trait uses `type Item` to associate the element type.
// For-loops desugar to calls to the iterator's next() method.

struct RangeIter {
    current: i32,
    end: i32,
}

impl MyIterator for RangeIter {
    type Item = i32
    fn next(&mut self) -> Option<i32> {
        if self.current < self.end {
            let val = self.current
            self.current = self.current + 1
            Some(val)
        } else {
            None
        }
    }
}

// ── Status Note ────────────────────────────────────────────────────────────
//
// Currently implemented:
//   [x] Associated type syntax in trait definitions — parsed and stored
//   [x] Associated type in impl blocks — `type Item = i32` parsed
//   [x] has_default flag for optional associated types
//
// Planned (Phase 8c):
//   [ ] T::Item type projection resolution
//   [ ] Inference with associated types
//   [ ] Normalization across impl chains
//   [ ] Graph/Container/Builder patterns via associated types

fn main() {
    let list = IntList { data: Vec::new() }
    let size = list.len()
    let empty = list.is_empty()

    let screen = Screen { w: 1920, h: 1080 }
    let area = screen.area()    // 1920 * 1080

    println(area)
}
