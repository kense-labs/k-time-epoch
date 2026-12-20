import std;
import time_epoch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let samples: i64[2] = [-86400, 1700000000];
    for s in 0..6 {
        for d in 0..6 {
            for si in 2 {
                let ts = samples[si];
                let want = s <= 4 && d <= 4;
                var conv: i64 = 0;
                let rc = time_epoch::convert_epoch(s, d, ts, conv);
                var ok = true;
                if want {
                    var back: i64 = 0;
                    if rc != 0 || time_epoch::convert_epoch(d, s, conv, back) != 0 || back != ts { ok = false; }
                    if s == d && conv != ts { ok = false; }
                } else {
                    if rc == 0 || conv != 0 { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
}
