// web_server.rl — minimal HTTP server demo using net.rl TCP primitives
//
// Demonstrates: struct init, string building, match-like routing, println.
// Does NOT actually listen (net.rl TCP binding requires native syscalls);
// instead simulates request dispatch to verify the routing logic compiles.

struct HttpRequest {
    method: String,
    path: String,
}

struct HttpResponseMsg {
    status: i32,
    body: String,
}

fn handle(req: &HttpRequest) -> HttpResponseMsg {
    let path = req.path.as_str()
    if path == "/" {
        return HttpResponseMsg { status: 200, body: String::from("Welcome!") }
    }
    if path == "/health" {
        return HttpResponseMsg { status: 200, body: String::from("ok") }
    }
    HttpResponseMsg { status: 404, body: String::from("Not Found") }
}

fn main() -> i32 {
    let r1 = HttpRequest { method: String::from("GET"), path: String::from("/") }
    let resp1 = handle(&r1)
    if resp1.status != 200 { return 1 }

    let r2 = HttpRequest { method: String::from("GET"), path: String::from("/health") }
    let resp2 = handle(&r2)
    if resp2.status != 200 { return 2 }

    let r3 = HttpRequest { method: String::from("GET"), path: String::from("/missing") }
    let resp3 = handle(&r3)
    if resp3.status != 404 { return 3 }

    println("web_server: ok")
    return 0
}
