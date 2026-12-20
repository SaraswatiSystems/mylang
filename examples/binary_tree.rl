// binary_tree.rl — Binary search tree implementation in MyLang
//
// Demonstrates recursive data types with Box<T>, pattern matching on
// enum variants, generic programming, and in-order traversal.

import std.mem.Box

// ── BST Definition ──────────────────────────────────────────────────────────
//
// A binary search tree is either:
//   - A Node containing a value and two subtrees (left and right)
//   - A Leaf (empty sentinel)
//
// Box<T> provides the indirection needed for recursive types.

enum Tree<T> {
    Node(T, Box<Tree<T>>, Box<Tree<T>>),
    Leaf,
}

// ── Insertion ───────────────────────────────────────────────────────────────
//
// Inserting into a BST: if the value is less than the current node,
// go left; if greater, go right; if equal, do nothing (no duplicates).

fn insert(tree: Tree<i32>, value: i32) -> Tree<i32> {
    match tree {
        Tree::Leaf -> Tree::Node(
            value,
            Box::new(Tree::Leaf),
            Box::new(Tree::Leaf)
        ),
        Tree::Node(v, left, right) -> {
            if value < v {
                Tree::Node(v, Box::new(insert(left.into_inner(), value)), right)
            } else if value > v {
                Tree::Node(v, left, Box::new(insert(right.into_inner(), value)))
            } else {
                // Duplicate — return unchanged
                Tree::Node(v, left, right)
            }
        }
    }
}

// ── Search ──────────────────────────────────────────────────────────────────
//
// Returns true if the value exists in the tree.

fn search(tree: &Tree<i32>, value: i32) -> bool {
    match tree {
        Tree::Leaf -> false,
        Tree::Node(v, left, right) -> {
            if value == *v {
                true
            } else if value < *v {
                search(left.deref(), value)
            } else {
                search(right.deref(), value)
            }
        }
    }
}

// ── Height ──────────────────────────────────────────────────────────────────
//
// The height of a tree is the length of the longest path from root to leaf.
// A Leaf has height 0; a single Node has height 1.

fn height(tree: &Tree<i32>) -> i32 {
    match tree {
        Tree::Leaf -> 0,
        Tree::Node(_, left, right) -> {
            let left_h = height(left.deref())
            let right_h = height(right.deref())
            if left_h > right_h {
                1 + left_h
            } else {
                1 + right_h
            }
        }
    }
}

// ── Size (node count) ───────────────────────────────────────────────────────

fn size(tree: &Tree<i32>) -> i32 {
    match tree {
        Tree::Leaf -> 0,
        Tree::Node(_, left, right) -> {
            1 + size(left.deref()) + size(right.deref())
        }
    }
}

// ── Minimum and Maximum ─────────────────────────────────────────────────────
//
// In a BST, the minimum is the leftmost node and the maximum is the
// rightmost node.

fn find_min(tree: &Tree<i32>) -> Option<i32> {
    match tree {
        Tree::Leaf -> None,
        Tree::Node(v, left, _) -> {
            match left.deref() {
                Tree::Leaf -> Some(*v),
                _ -> find_min(left.deref()),
            }
        }
    }
}

fn find_max(tree: &Tree<i32>) -> Option<i32> {
    match tree {
        Tree::Leaf -> None,
        Tree::Node(v, _, right) -> {
            match right.deref() {
                Tree::Leaf -> Some(*v),
                _ -> find_max(right.deref()),
            }
        }
    }
}

// ── In-order Traversal ──────────────────────────────────────────────────────
//
// In-order traversal visits: left subtree, current node, right subtree.
// For a BST, this produces values in sorted order.

fn in_order(tree: &Tree<i32>, result: &mut Vec<i32>) {
    match tree {
        Tree::Leaf -> {},
        Tree::Node(v, left, right) -> {
            in_order(left.deref(), result)
            result.push(*v)
            in_order(right.deref(), result)
        }
    }
}

// ── Pre-order Traversal ─────────────────────────────────────────────────────
//
// Pre-order visits: current node, left subtree, right subtree.
// Useful for serializing/copying a tree.

fn pre_order(tree: &Tree<i32>, result: &mut Vec<i32>) {
    match tree {
        Tree::Leaf -> {},
        Tree::Node(v, left, right) -> {
            result.push(*v)
            pre_order(left.deref(), result)
            pre_order(right.deref(), result)
        }
    }
}

// ── Is the tree a valid BST? ────────────────────────────────────────────────
//
// Validates the BST invariant: every value in the left subtree is less
// than the node, and every value in the right subtree is greater.

fn is_bst_helper(tree: &Tree<i32>, min: i32, max: i32) -> bool {
    match tree {
        Tree::Leaf -> true,
        Tree::Node(v, left, right) -> {
            if *v <= min or *v >= max {
                false
            } else {
                is_bst_helper(left.deref(), min, *v)
                    and is_bst_helper(right.deref(), *v, max)
            }
        }
    }
}

fn is_valid_bst(tree: &Tree<i32>) -> bool {
    is_bst_helper(tree, -2147483648, 2147483647)
}

// ── Leaf count ──────────────────────────────────────────────────────────────

fn count_leaves(tree: &Tree<i32>) -> i32 {
    match tree {
        Tree::Leaf -> 0,
        Tree::Node(_, left, right) -> {
            let left_tree = left.deref()
            let right_tree = right.deref()
            match (left_tree, right_tree) {
                (Tree::Leaf, Tree::Leaf) -> 1,
                _ -> count_leaves(left_tree) + count_leaves(right_tree),
            }
        }
    }
}

// ── Entry Point ─────────────────────────────────────────────────────────────

fn main() {
    // Build a BST by inserting values one at a time
    //
    //         8
    //        / \
    //       3   10
    //      / \    \
    //     1   6    14
    //        / \   /
    //       4   7 13

    let mut tree = Tree::Leaf
    tree = insert(tree, 8)
    tree = insert(tree, 3)
    tree = insert(tree, 10)
    tree = insert(tree, 1)
    tree = insert(tree, 6)
    tree = insert(tree, 14)
    tree = insert(tree, 4)
    tree = insert(tree, 7)
    tree = insert(tree, 13)

    // Basic properties
    println("Height: {}", height(&tree))          // 4
    println("Size: {}", size(&tree))              // 9
    println("Leaves: {}", count_leaves(&tree))    // 4
    println("Valid BST: {}", is_valid_bst(&tree)) // true

    // Search
    println("Contains 6: {}", search(&tree, 6))   // true
    println("Contains 5: {}", search(&tree, 5))   // false
    println("Contains 14: {}", search(&tree, 14)) // true

    // Min and max
    match find_min(&tree) {
        Some(v) -> println("Min: {}", v),    // 1
        None -> println("Tree is empty"),
    }
    match find_max(&tree) {
        Some(v) -> println("Max: {}", v),    // 14
        None -> println("Tree is empty"),
    }

    // In-order traversal: sorted output
    let mut sorted = Vec::new()
    in_order(&tree, &mut sorted)
    println("In-order: {:?}", sorted)   // [1, 3, 4, 6, 7, 8, 10, 13, 14]

    // Pre-order traversal
    let mut pre = Vec::new()
    pre_order(&tree, &mut pre)
    println("Pre-order: {:?}", pre)     // [8, 3, 1, 6, 4, 7, 10, 14, 13]

    // Duplicate insertion is a no-op
    let tree2 = insert(tree, 6)
    println("Size after duplicate insert: {}", size(&tree2))  // still 9
}
