// bf_compiler.rl — Brainfuck compiler that emits C, testing the native pipeline end-to-end
//
// Reads a BF program string and translates each instruction to C output.
// Exercises: string iteration, match-like dispatch, string building.

fn bf_compile(program: &str) -> String {
    let mut out = String::new()
    out.push_str("#include <stdio.h>\n")
    out.push_str("int main() {\n")
    out.push_str("  char tape[30000] = {0};\n")
    out.push_str("  char *ptr = tape;\n")
    let n = program.len() as i32
    let mut i = 0
    let mut indent = 2
    while i < n {
        let c = program.char_at(i)
        let mut j = 0
        while j < indent { out.push(' '); j = j + 1 }
        if c == '>' { out.push_str("++ptr;\n") }
        if c == '<' { out.push_str("--ptr;\n") }
        if c == '+' { out.push_str("++*ptr;\n") }
        if c == '-' { out.push_str("--*ptr;\n") }
        if c == '.' { out.push_str("putchar(*ptr);\n") }
        if c == ',' { out.push_str("*ptr = getchar();\n") }
        if c == '[' { out.push_str("while (*ptr) {\n"); indent = indent + 2 }
        if c == ']' { indent = indent - 2; out.push_str("}\n") }
        i = i + 1
    }
    out.push_str("  return 0;\n}\n")
    out
}

fn main() -> i32 {
    // "Hello World!" in brainfuck
    let prog = "++++++++[>++++[>++>+++>+++>+<<<<-]>+>+>->>+[<]<-]>>.>---.+++++++..+++.>>.<-.<.+++.------.--------.>>+.>++."
    let c_code = bf_compile(prog)
    let len = c_code.len() as i32
    if len > 100 {
        println("bf_compiler: ok")
        return 0
    }
    println("bf_compiler: FAIL")
    return 1
}
