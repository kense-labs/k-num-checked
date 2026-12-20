import std;
import num_checked from "..";
fn main() {
    let hi = 9223372036854775807; let lo = -hi - 1; var v = 123;
    assert(num_checked::checked_add(hi, 1, v) == 1 && v == 123);
    assert(num_checked::checked_add(lo, hi, v) == 0 && v == -1);
    assert(num_checked::checked_sub(0, lo, v) == 1 && v == -1);
    assert(num_checked::checked_sub(10, 3, v) == 0 && v == 7);
    assert(num_checked::checked_mul(-4294967296, 2147483648, v) == 0 && v == lo);
    assert(num_checked::checked_mul(lo, -1, v) == 1 && v == lo);
    assert(num_checked::checked_diagnostic(num_checked::checked_div(lo, -1, true, v)) == "overflow" && v == lo);
    assert(num_checked::checked_div(1, 0, false, v) == 2 && num_checked::checked_div(-7, 3, true, v) == 3 && v == lo);
    var b = 0; assert(num_checked::checked_div(-7, 3, false, b) == 0 && b == -2 && v == lo);
    for i in 256 { for j in 256 { let a = i - 128; let x = j - 128; assert(num_checked::checked_mul(a, x, b) == 0 && b == a * x && num_checked::checked_add(a, x, b) == 0 && b == a + x); } }
    print("E2E OK");
}
