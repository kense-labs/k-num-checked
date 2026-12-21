namespace num_checked;
import std;

inline fn checked_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "overflow"; }
    if rc == 2 { return "division by zero"; }
    return "inexact";
}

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

inline fn checked_rem(a: i64, b: i64, out: i64&) -> i64 {
    if b == 0 { return 2; }
    if a == -9223372036854775807 - 1 && b == -1 { return 1; }
    out = rem(a, b); return 0;
}

inline fn checked_neg(a: i64, out: i64&) -> i64 {
    if a == -9223372036854775807 - 1 { return 1; }
    out = -a; return 0;
}

inline fn checked_abs(a: i64, out: i64&) -> i64 {
    if a == -9223372036854775807 - 1 { return 1; }
    out = if a < 0 { -a } else { a }; return 0;
}

inline fn checked_shl(a: i64, shift: i64, out: i64&) -> i64 {
    if shift < 0 || shift >= 64 { return 1; }
    out = a << shift; return 0;
}

inline fn checked_shr(a: i64, shift: i64, out: i64&) -> i64 {
    if shift < 0 || shift >= 64 { return 1; }
    out = a >> shift; return 0;
}

inline fn checked_pow(base: i64, exp: i64, out: i64&) -> i64 {
    if exp < 0 { return 1; }
    var res: i64 = 1;
    var b = base;
    var e = exp;
    while e > 0 {
        if (e & 1) != 0 {
            var tmp: i64 = 0;
            if checked_mul(res, b, tmp) != 0 { return 1; }
            res = tmp;
        }
        e >>= 1;
        if e > 0 {
            var tmp: i64 = 0;
            if checked_mul(b, b, tmp) != 0 { return 1; }
            b = tmp;
        }
    }
    out = res; return 0;
}
