// game_of_life.rl — Conway's Game of Life in MyLang
//
// Simulates Conway's Game of Life on a fixed 40x20 grid.
// Seeds a classic "glider" pattern near the top-left corner and
// advances the simulation for 20 generations, printing the board
// after each step.
//
// The board is stored as a flat Vec<i32> with one slot per cell
// (0 = dead, 1 = alive). Index = y * WIDTH + x.
//
// Rules of Life:
//   - A live cell with 2 or 3 live neighbors stays alive.
//   - A dead cell with exactly 3 live neighbors becomes alive.
//   - All other cells die or stay dead.

fn WIDTH() -> i32 { 40 }
fn HEIGHT() -> i32 { 20 }
fn GENERATIONS() -> i32 { 20 }

// Create a fresh all-dead board of WIDTH*HEIGHT cells.
fn gol_new_board() -> Vec<i32> {
    let mut b: Vec<i32> = Vec::new()
    let mut i = 0
    while i < WIDTH() * HEIGHT() {
        b.push(0)
        i = i + 1
    }
    b
}

// Write a value into the board at (x, y). Out-of-bounds writes are ignored.
fn gol_set(b: &mut Vec<i32>, x: i32, y: i32, val: i32) {
    if x < 0 || x >= WIDTH() || y < 0 || y >= HEIGHT() { return }
    b.set((y * WIDTH() + x) as usize, val)
}

// Read a cell from the board. Out-of-bounds reads return 0 (dead).
fn gol_get(b: &Vec<i32>, x: i32, y: i32) -> i32 {
    if x < 0 || x >= WIDTH() || y < 0 || y >= HEIGHT() { return 0 }
    b[(y * WIDTH() + x) as usize]
}

// Seed a classic glider starting at (ox, oy):
//   .#.
//   ..#
//   ###
fn gol_seed_glider(b: &mut Vec<i32>, ox: i32, oy: i32) {
    gol_set(b, ox + 1, oy + 0, 1)
    gol_set(b, ox + 2, oy + 1, 1)
    gol_set(b, ox + 0, oy + 2, 1)
    gol_set(b, ox + 1, oy + 2, 1)
    gol_set(b, ox + 2, oy + 2, 1)
}

// Count the live neighbors of cell (x, y). The cell itself is not counted.
fn gol_neighbors(b: &Vec<i32>, x: i32, y: i32) -> i32 {
    let mut count = 0
    let mut dy = 0 - 1
    while dy <= 1 {
        let mut dx = 0 - 1
        while dx <= 1 {
            if dx != 0 || dy != 0 {
                count = count + gol_get(b, x + dx, y + dy)
            }
            dx = dx + 1
        }
        dy = dy + 1
    }
    count
}

// Compute the next generation and return it as a new board.
fn gol_step(b: &Vec<i32>) -> Vec<i32> {
    let mut next = gol_new_board()
    let mut y = 0
    while y < HEIGHT() {
        let mut x = 0
        while x < WIDTH() {
            let n = gol_neighbors(b, x, y)
            let cur = gol_get(b, x, y)
            let mut alive = 0
            if cur == 1 {
                if n == 2 || n == 3 { alive = 1 }
            } else {
                if n == 3 { alive = 1 }
            }
            gol_set(&mut next, x, y, alive)
            x = x + 1
        }
        y = y + 1
    }
    next
}

// Print the board: '#' for alive, '.' for dead. One row per line.
fn gol_print(b: &Vec<i32>) {
    let mut y = 0
    while y < HEIGHT() {
        let mut line = String::new()
        let mut x = 0
        while x < WIDTH() {
            if gol_get(b, x, y) == 1 {
                line.push_str("#")
            } else {
                line.push_str(".")
            }
            x = x + 1
        }
        println(line.as_str())
        y = y + 1
    }
}

fn main() {
    println("=== Conway's Game of Life ===")
    println("Grid: 40 x 20, running 20 generations with a glider seed")

    let mut board = gol_new_board()
    gol_seed_glider(&mut board, 2, 2)

    let mut gen = 0
    while gen < GENERATIONS() {
        println("")
        println("--- generation ---")
        gol_print(&board)
        board = gol_step(&board)
        gen = gen + 1
    }

    println("")
    println("=== done ===")
}
