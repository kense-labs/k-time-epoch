namespace time_epoch_core;
import std;

// Offset in seconds of each epoch's zero-point relative to Unix (1970-01-01 = 0)
// 0=Unix (1970), 1=NTP (1900), 2=GPS (1980-01-06), 3=Win (1601), 4=HFS+ (1904)
fn epoch_unix_base(kind: i64) -> i64 {
    if kind == 0 { return 0; }
    if kind == 1 { return -2208988800; }
    if kind == 2 { return 315964800; }
    if kind == 3 { return -11644473600; }
    if kind == 4 { return -2082844800; }
    return 0;
}
