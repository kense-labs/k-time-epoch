import std;
import time_epoch from "..";

fn main() {
    var out: i64 = 0;
    // 01: Unix 0 -> NTP is 2208988800, Unix 315964800 -> GPS is 0
    assert(time_epoch::convert_epoch(0, 1, 0, out) == 0 && out == 2208988800);
    assert(time_epoch::convert_epoch(0, 2, 315964800, out) == 0 && out == 0);
    assert(time_epoch::convert_epoch(0, 3, 0, out) == 0 && out == 11644473600);

    // 02: unknown epoch diagnostic
    let rc_bad = time_epoch::convert_epoch(5, 0, 0, out);
    assert(rc_bad == 1 && time_epoch::epoch_diagnostic(rc_bad) == "unknown epoch identifier");

    // 03: roundtrip across HFS+ and negative Unix timestamp
    var hfs:  i64 = 0;
    var back: i64 = 0;
    assert(time_epoch::convert_epoch(0, 4, -86400, hfs) == 0);
    assert(time_epoch::convert_epoch(4, 0, hfs, back) == 0 && back == -86400);

    // 04: out-of-range timestamp diagnostic
    let rc_rng = time_epoch::convert_epoch(0, 1, 2000000000000, out);
    assert(rc_rng == 2 && time_epoch::epoch_diagnostic(rc_rng) == "timestamp out of safe conversion range");
    assert(time_epoch::epoch_diagnostic(0) == "ok");
    print("E2E OK");
}
