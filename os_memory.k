namespace os_memory;

import std;
import .internal.os_memory_core;

struct MemSnapshot {
    ok:             bool = false,
    rc:             i64  = 0,
    total_mb:       i64  = 0,
    used_mb:        i64  = 0,
    avail_mb:       i64  = 0,
    usage_permille: i64  = 0,
}

inline fn memory_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "platform memory telemetry unavailable"; }
    return "inconsistent memory counters";
}

inline fn memory_stats(supported: bool, total_mb: i64, used_mb: i64, avail_mb: i64) -> MemSnapshot {
    if !supported {
        return MemSnapshot { ok: false, rc: 1, .. };
    }
    if total_mb <= 0 || used_mb < 0 || avail_mb < 0 {
        return MemSnapshot { ok: false, rc: 2, .. };
    }
    if used_mb > total_mb || avail_mb > total_mb {
        return MemSnapshot { ok: false, rc: 2, .. };
    }
    let pm = os_memory_core::usage_permille(used_mb, total_mb);
    return MemSnapshot { ok: true, rc: 0, total_mb: total_mb, used_mb: used_mb, avail_mb: avail_mb, usage_permille: pm };
}
