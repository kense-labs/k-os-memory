import std;
import os_memory from "..";

fn main() {
    let s = os_memory::memory_stats(true, 16000, 4000, 12000);
    assert(s.ok && s.usage_permille == 250 && s.avail_mb == 12000);

    let unsup = os_memory::memory_stats(false, 16000, 4000, 12000);
    assert(!unsup.ok && unsup.rc == 1);
    assert(os_memory::memory_diagnostic(unsup.rc) == "platform memory telemetry unavailable");

    let bad = os_memory::memory_stats(true, 1000, 500, 1200);
    assert(!bad.ok && bad.rc == 2);
    assert(os_memory::memory_diagnostic(99) == "inconsistent memory counters");
    let e2 = os_memory::memory_stats(true, 0, 0, 0);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
