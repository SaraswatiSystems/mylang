fn main() {
    let mut grid: Vec<Vec<i32>> = Vec::new()
    let mut r = 0
    while r < 2 {
        let mut row: Vec<i32> = Vec::new()
        let mut c = 0
        while c < 3 {
            row.push(r * 10 + c)
            c = c + 1
        }
        grid.push(row)
        r = r + 1
    }
    println(grid.len())
    println(grid.get(1).get(2))
    println(grid[0][1])
}
