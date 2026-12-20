import std;
import os_memory from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vals = [0, 500, 1000, 1500];
    for sup in 0..2 {
        for ui in 0..4 {
            for ai in 0..4 {
                let used = vals[ui];
                let avail = vals[ai];
                let exp = sup == 1 && used <= 1000 && avail <= 1000;
                let r = os_memory::memory_stats(sup == 1, 1000, used, avail);
                let post = if exp { r.rc == 0 && r.usage_permille == used } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
