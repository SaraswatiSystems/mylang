// mini_database.rl — A simple in-memory database in MyLang
//
// This example builds a small in-memory record store that supports
// CRUD operations (create, read, update, delete), queries with
// filtering and sorting, and pretty-printed table output.
//
// Concepts demonstrated:
//   - Structs with multiple fields
//   - impl blocks and methods
//   - Vec as a collection store
//   - Option/Result for safe lookups
//   - Closures for flexible filtering
//   - Pattern matching on query results
//   - String formatting for table display

// ---------------------------------------------------------------------------
// Record and Database definitions
// ---------------------------------------------------------------------------

/// A single record in the database.
struct Record {
    id: i32,
    name: String,
    age: i32,
    email: String,
}

impl Record {
    /// Create a new record with the given fields.
    fn new(id: i32, name: &str, age: i32, email: &str) -> Record {
        Record {
            id: id,
            name: name.to_string(),
            age: age,
            email: email.to_string(),
        }
    }

    /// Format a record as a table row.
    fn to_row(&self) -> String {
        format("| {:>4} | {:<20} | {:>3} | {:<30} |",
            self.id, self.name, self.age, self.email)
    }
}

/// A simple in-memory database holding a collection of records.
struct Database {
    records: Vec<Record>,
    next_id: i32,
}

impl Database {
    /// Create an empty database.
    fn new() -> Database {
        Database {
            records: Vec::new(),
            next_id: 1,
        }
    }

    // -- CREATE ---------------------------------------------------------------

    /// Insert a new record. The id is auto-assigned.
    /// Returns the id of the newly inserted record.
    fn insert(&mut self, name: &str, age: i32, email: &str) -> i32 {
        let id = self.next_id
        let record = Record::new(id, name, age, email)
        self.records.push(record)
        self.next_id = self.next_id + 1
        id
    }

    // -- READ -----------------------------------------------------------------

    /// Find a record by its id. Returns None if not found.
    fn find_by_id(&self, id: i32) -> Option<&Record> {
        let mut i = 0
        while i < self.records.len() {
            if self.records[i].id == id {
                return Some(&self.records[i])
            }
            i = i + 1
        }
        None
    }

    /// Find the first record whose name matches exactly.
    fn find_by_name(&self, name: &str) -> Option<&Record> {
        let mut i = 0
        while i < self.records.len() {
            if self.records[i].name == name {
                return Some(&self.records[i])
            }
            i = i + 1
        }
        None
    }

    /// Find all records matching a predicate. Returns a new Vec of references.
    fn filter(&self, predicate: fn(&Record) -> bool) -> Vec<&Record> {
        let mut results: Vec<&Record> = Vec::new()
        let mut i = 0
        while i < self.records.len() {
            if predicate(&self.records[i]) {
                results.push(&self.records[i])
            }
            i = i + 1
        }
        results
    }

    /// Return total number of records.
    fn count(&self) -> i32 {
        self.records.len()
    }

    // -- UPDATE ---------------------------------------------------------------

    /// Update the name and email of a record by id.
    /// Returns true if the record was found and updated.
    fn update(&mut self, id: i32, new_name: &str, new_email: &str) -> bool {
        let mut i = 0
        while i < self.records.len() {
            if self.records[i].id == id {
                self.records[i].name = new_name.to_string()
                self.records[i].email = new_email.to_string()
                return true
            }
            i = i + 1
        }
        false
    }

    /// Update the age of a record by id.
    fn update_age(&mut self, id: i32, new_age: i32) -> bool {
        let mut i = 0
        while i < self.records.len() {
            if self.records[i].id == id {
                self.records[i].age = new_age
                return true
            }
            i = i + 1
        }
        false
    }

    // -- DELETE ---------------------------------------------------------------

    /// Delete a record by id. Returns true if found and deleted.
    fn delete(&mut self, id: i32) -> bool {
        let mut i = 0
        while i < self.records.len() {
            if self.records[i].id == id {
                self.records.remove(i)
                return true
            }
            i = i + 1
        }
        false
    }

    // -- QUERY HELPERS --------------------------------------------------------

    /// Return records sorted by age (ascending). Returns a new Vec.
    fn sort_by_age(&self) -> Vec<&Record> {
        let mut refs: Vec<&Record> = Vec::new()
        let mut i = 0
        while i < self.records.len() {
            refs.push(&self.records[i])
            i = i + 1
        }
        // Simple insertion sort on the reference vector
        let n = refs.len()
        let mut i = 1
        while i < n {
            let key = refs[i]
            let mut j = i - 1
            while j >= 0 and refs[j].age > key.age {
                refs[j + 1] = refs[j]
                j = j - 1
            }
            refs[j + 1] = key
            i = i + 1
        }
        refs
    }

    /// Return records sorted by name (ascending). Returns a new Vec.
    fn sort_by_name(&self) -> Vec<&Record> {
        let mut refs: Vec<&Record> = Vec::new()
        let mut i = 0
        while i < self.records.len() {
            refs.push(&self.records[i])
            i = i + 1
        }
        let n = refs.len()
        let mut i = 1
        while i < n {
            let key = refs[i]
            let mut j = i - 1
            while j >= 0 and refs[j].name > key.name {
                refs[j + 1] = refs[j]
                j = j - 1
            }
            refs[j + 1] = key
            i = i + 1
        }
        refs
    }

    // -- DISPLAY --------------------------------------------------------------

    /// Print the separator line for the table.
    fn print_separator(&self) {
        println("+------+----------------------+-----+--------------------------------+")
    }

    /// Print the table header.
    fn print_header(&self) {
        self.print_separator()
        println("|   ID | Name                 | Age | Email                          |")
        self.print_separator()
    }

    /// Pretty-print all records as a table.
    fn print_table(&self) {
        if self.records.is_empty() {
            println("  (no records)")
            return
        }
        self.print_header()
        let mut i = 0
        while i < self.records.len() {
            println(self.records[i].to_row())
            i = i + 1
        }
        self.print_separator()
        println("  ({} record(s))", self.count())
    }

    /// Pretty-print a filtered set of records.
    fn print_results(&self, results: &Vec<&Record>) {
        if results.is_empty() {
            println("  (no matching records)")
            return
        }
        self.print_header()
        let mut i = 0
        while i < results.len() {
            println(results[i].to_row())
            i = i + 1
        }
        self.print_separator()
        println("  ({} matching record(s))", results.len())
    }
}

// ---------------------------------------------------------------------------
// Main — demonstrate the database operations
// ---------------------------------------------------------------------------

fn main() {
    println("=== Mini In-Memory Database ===\n")

    let mut db = Database::new()

    // -- INSERT some records --------------------------------------------------
    println("--- Inserting records ---")
    db.insert("Alice Johnson",   30, "alice@example.com")
    db.insert("Bob Smith",       25, "bob@example.com")
    db.insert("Charlie Brown",   35, "charlie@example.com")
    db.insert("Diana Prince",    28, "diana@example.com")
    db.insert("Eve Williams",    32, "eve@example.com")
    db.insert("Frank Castle",    45, "frank@example.com")
    db.insert("Grace Hopper",    85, "grace@example.com")
    db.insert("Hank Pym",        40, "hank@example.com")
    println("Inserted {} records.\n", db.count())

    // -- DISPLAY all records --------------------------------------------------
    println("--- All records ---")
    db.print_table()
    println("")

    // -- FIND by id -----------------------------------------------------------
    println("--- Find by ID ---")
    match db.find_by_id(3) {
        Some(record) -> println("  Found: {} (age {})", record.name, record.age)
        None -> println("  Not found")
    }
    match db.find_by_id(99) {
        Some(record) -> println("  Found: {}", record.name)
        None -> println("  ID 99: not found")
    }
    println("")

    // -- FIND by name ---------------------------------------------------------
    println("--- Find by name ---")
    match db.find_by_name("Diana Prince") {
        Some(record) -> println("  Found: {} (id={}, email={})", record.name, record.id, record.email)
        None -> println("  Not found")
    }
    println("")

    // -- FILTER queries -------------------------------------------------------
    println("--- Filter: age > 30 ---")
    let older = db.filter(|r| r.age > 30)
    db.print_results(&older)
    println("")

    println("--- Filter: name contains 'a' ---")
    let with_a = db.filter(|r| r.name.contains("a"))
    db.print_results(&with_a)
    println("")

    println("--- Filter: age between 25 and 35 ---")
    let mid_range = db.filter(|r| r.age >= 25 and r.age <= 35)
    db.print_results(&mid_range)
    println("")

    // -- SORT queries ---------------------------------------------------------
    println("--- Sorted by age ---")
    let by_age = db.sort_by_age()
    db.print_results(&by_age)
    println("")

    println("--- Sorted by name ---")
    let by_name = db.sort_by_name()
    db.print_results(&by_name)
    println("")

    // -- UPDATE ---------------------------------------------------------------
    println("--- Update record ID 2 ---")
    let updated = db.update(2, "Robert Smith", "robert.smith@example.com")
    println("  Updated: {}", updated)
    db.update_age(2, 26)
    match db.find_by_id(2) {
        Some(r) -> println("  Now: {} age={} email={}", r.name, r.age, r.email)
        None -> println("  Error: record disappeared!")
    }
    println("")

    // -- DELETE ---------------------------------------------------------------
    println("--- Delete record ID 6 ---")
    let deleted = db.delete(6)
    println("  Deleted: {}", deleted)
    println("  Record count: {}", db.count())
    println("")

    // Delete a non-existent record
    println("--- Delete record ID 99 (does not exist) ---")
    let deleted2 = db.delete(99)
    println("  Deleted: {}", deleted2)
    println("")

    // -- FINAL STATE ----------------------------------------------------------
    println("--- Final database state ---")
    db.print_table()

    println("\n=== Mini database demo complete ===")
}
