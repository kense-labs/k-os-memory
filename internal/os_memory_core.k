namespace os_memory_core;

import std;

fn usage_permille(used: i64, total: i64) -> i64 {
    return (used * 1000) / total;
}
