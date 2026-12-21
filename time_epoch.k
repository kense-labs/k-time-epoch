namespace time_epoch;
import std;
import .internal.time_epoch_core;

struct EpochStamp {
    epoch_kind: i64 = 0,
    seconds:    i64 = 0,
}

inline fn epoch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown epoch identifier"; }
    return "timestamp out of safe conversion range";
}

inline fn convert_epoch(src_epoch: i64, dst_epoch: i64, sec: i64, out_sec: i64&) -> i64 {
    out_sec = 0;
    if src_epoch < 0 || src_epoch > 4 || dst_epoch < 0 || dst_epoch > 4 {
        return 1;
    }
    let lim: i64 = 1000000000000;
    if sec < -lim || sec > lim {
        return 2;
    }
    let unix_sec = sec + time_epoch_core::epoch_unix_base(src_epoch);
    out_sec = unix_sec - time_epoch_core::epoch_unix_base(dst_epoch);
    return 0;
}
