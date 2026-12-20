// builder_pattern.rl — The Builder Pattern in MyLang
//
// The builder pattern is used to construct complex objects step by step.
// It is especially useful when a struct has many optional fields, since
// it avoids long argument lists and lets the caller set only what they need.
//
// This example shows:
//   - A Config struct with many fields (some optional)
//   - A ConfigBuilder that uses method chaining
//   - A build() method that produces the final Config
//   - Error handling for required fields

// ── The target struct ────────────────────────────────────────────────────────

@derive(Clone, Debug)
struct Config {
    host: String,
    port: u16,
    max_connections: u32,
    timeout_ms: u64,
    use_tls: bool,
    database_url: String,
    log_level: LogLevel,
    worker_threads: u32,
}

@derive(Clone, Debug, PartialEq)
enum LogLevel {
    Trace,
    Debug,
    Info,
    Warn,
    Error,
}

fn LogLevel.name(&self) -> &str {
    match self {
        LogLevel::Trace -> "TRACE",
        LogLevel::Debug -> "DEBUG",
        LogLevel::Info  -> "INFO",
        LogLevel::Warn  -> "WARN",
        LogLevel::Error -> "ERROR",
    }
}

// ── The builder ──────────────────────────────────────────────────────────────

struct ConfigBuilder {
    host: Option<String>,
    port: u16,
    max_connections: u32,
    timeout_ms: u64,
    use_tls: bool,
    database_url: Option<String>,
    log_level: LogLevel,
    worker_threads: u32,
}

impl ConfigBuilder {
    // Create a new builder with sensible defaults
    fn new() -> ConfigBuilder {
        ConfigBuilder {
            host: None,
            port: 8080,
            max_connections: 100,
            timeout_ms: 30000,
            use_tls: false,
            database_url: None,
            log_level: LogLevel::Info,
            worker_threads: 4,
        }
    }

    // Required: set the host
    fn host(self, host: String) -> ConfigBuilder {
        ConfigBuilder {
            host: Some(host),
            port: self.port,
            max_connections: self.max_connections,
            timeout_ms: self.timeout_ms,
            use_tls: self.use_tls,
            database_url: self.database_url,
            log_level: self.log_level,
            worker_threads: self.worker_threads,
        }
    }

    // Optional: override the default port
    fn port(self, port: u16) -> ConfigBuilder {
        ConfigBuilder {
            host: self.host,
            port: port,
            max_connections: self.max_connections,
            timeout_ms: self.timeout_ms,
            use_tls: self.use_tls,
            database_url: self.database_url,
            log_level: self.log_level,
            worker_threads: self.worker_threads,
        }
    }

    // Optional: set maximum connection count
    fn max_connections(self, n: u32) -> ConfigBuilder {
        ConfigBuilder {
            host: self.host,
            port: self.port,
            max_connections: n,
            timeout_ms: self.timeout_ms,
            use_tls: self.use_tls,
            database_url: self.database_url,
            log_level: self.log_level,
            worker_threads: self.worker_threads,
        }
    }

    // Optional: set timeout in milliseconds
    fn timeout_ms(self, ms: u64) -> ConfigBuilder {
        ConfigBuilder {
            host: self.host,
            port: self.port,
            max_connections: self.max_connections,
            timeout_ms: ms,
            use_tls: self.use_tls,
            database_url: self.database_url,
            log_level: self.log_level,
            worker_threads: self.worker_threads,
        }
    }

    // Optional: enable TLS
    fn use_tls(self, enabled: bool) -> ConfigBuilder {
        ConfigBuilder {
            host: self.host,
            port: self.port,
            max_connections: self.max_connections,
            timeout_ms: self.timeout_ms,
            use_tls: enabled,
            database_url: self.database_url,
            log_level: self.log_level,
            worker_threads: self.worker_threads,
        }
    }

    // Required: set the database URL
    fn database_url(self, url: String) -> ConfigBuilder {
        ConfigBuilder {
            host: self.host,
            port: self.port,
            max_connections: self.max_connections,
            timeout_ms: self.timeout_ms,
            use_tls: self.use_tls,
            database_url: Some(url),
            log_level: self.log_level,
            worker_threads: self.worker_threads,
        }
    }

    // Optional: set the log level
    fn log_level(self, level: LogLevel) -> ConfigBuilder {
        ConfigBuilder {
            host: self.host,
            port: self.port,
            max_connections: self.max_connections,
            timeout_ms: self.timeout_ms,
            use_tls: self.use_tls,
            database_url: self.database_url,
            log_level: level,
            worker_threads: self.worker_threads,
        }
    }

    // Optional: set the number of worker threads
    fn worker_threads(self, n: u32) -> ConfigBuilder {
        ConfigBuilder {
            host: self.host,
            port: self.port,
            max_connections: self.max_connections,
            timeout_ms: self.timeout_ms,
            use_tls: self.use_tls,
            database_url: self.database_url,
            log_level: self.log_level,
            worker_threads: n,
        }
    }

    // Consume the builder and produce a Config, or an error if required
    // fields are missing.
    fn build(self) -> Result<Config, String> {
        let host = match self.host {
            Some(h) -> h,
            None -> return Err("host is required"),
        }

        let db_url = match self.database_url {
            Some(u) -> u,
            None -> return Err("database_url is required"),
        }

        Ok(Config {
            host: host,
            port: self.port,
            max_connections: self.max_connections,
            timeout_ms: self.timeout_ms,
            use_tls: self.use_tls,
            database_url: db_url,
            log_level: self.log_level,
            worker_threads: self.worker_threads,
        })
    }
}

// ── Helper: display a Config ─────────────────────────────────────────────────

fn print_config(cfg: &Config) {
    println("=== Server Configuration ===")
    println(cfg.host)
    println(cfg.port)
    println(cfg.max_connections)
    println(cfg.timeout_ms)
    println(cfg.use_tls)
    println(cfg.database_url)
    println(cfg.log_level.name())
    println(cfg.worker_threads)
}

// ── Main: putting it all together ────────────────────────────────────────────

fn main() {
    // Build a production config with method chaining
    let prod_config = ConfigBuilder::new()
        .host("api.example.com".to_string())
        .port(443)
        .max_connections(1000)
        .timeout_ms(5000)
        .use_tls(true)
        .database_url("postgres://prod-db:5432/app".to_string())
        .log_level(LogLevel::Warn)
        .worker_threads(16)
        .build()

    match prod_config {
        Ok(cfg) -> print_config(&cfg),
        Err(e)  -> println(e),
    }

    // Build a dev config using mostly defaults
    let dev_config = ConfigBuilder::new()
        .host("localhost".to_string())
        .database_url("sqlite://dev.db".to_string())
        .log_level(LogLevel::Debug)
        .build()

    match dev_config {
        Ok(cfg) -> print_config(&cfg),
        Err(e)  -> println(e),
    }

    // Attempting to build without required fields produces an error
    let bad_config = ConfigBuilder::new()
        .port(9090)
        .build()

    match bad_config {
        Ok(_)  -> println("unexpected success"),
        Err(e) -> println(e),  // "host is required"
    }
}
