namespace num_checked;
import std;
inline fn checked_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "overflow"; } if rc == 2 { return "division by zero"; } return "inexact"; }
inline fn checked_add(a: i64, b: i64, out: i64&) -> i64 {
    let hi = 9223372036854775807; let lo = -hi - 1;
    if (b > 0 && a > hi - b) || (b < 0 && a < lo - b) { return 1; }
    out = a + b; return 0;
}
inline fn checked_sub(a: i64, b: i64, out: i64&) -> i64 {
    let hi = 9223372036854775807; let lo = -hi - 1;
    if (b > 0 && a < lo + b) || (b < 0 && a > hi + b) { return 1; }
    out = a - b; return 0;
}
inline fn checked_mul(a: i64, b: i64, out: i64&) -> i64 {
    if a >= -3037000499 && a <= 3037000499 && b >= -3037000499 && b <= 3037000499 { out = a * b; return 0; }
    let hi = 9223372036854775807; let lo = -hi - 1;
    if a > 0 && (b > hi / a || b < lo / a) { return 1; }
    if a < 0 && ((b > 0 && a < lo / b) || (b < 0 && a < hi / b)) { return 1; }
    out = a * b; return 0;
}
inline fn checked_div(a: i64, b: i64, exact: bool, out: i64&) -> i64 {
    if b == 0 { return 2; }
    if a == -9223372036854775807 - 1 && b == -1 { return 1; }
    if exact && rem(a, b) != 0 { return 3; }
    out = a / b; return 0;
}
