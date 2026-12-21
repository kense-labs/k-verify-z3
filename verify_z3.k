namespace verify_z3;

import std;
import .internal.verify_z3_core;

struct SatResult {
    ok:      bool = false,
    rc:      i64  = 0,
    sat:     bool = false,
    witness: i64  = 0,
}

inline fn z3_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "solver_timeout_fail_closed"; }
    if rc == 2 { return "invalid_interval_bounds"; }
    return "unknown_error";
}

inline fn check_sat(a_lo: i64, a_hi: i64, b_lo: i64, b_hi: i64, timed_out: bool) -> SatResult {
    if timed_out {
        return SatResult { ok: false, rc: 1, sat: false, witness: 0 };
    }
    if a_lo > a_hi || b_lo > b_hi {
        return SatResult { ok: false, rc: 2, sat: false, witness: 0 };
    }
    let lo = verify_z3_core::max_i64(a_lo, b_lo);
    let hi = verify_z3_core::min_i64(a_hi, b_hi);
    if lo <= hi {
        return SatResult { ok: true, rc: 0, sat: true, witness: lo };
    }
    return SatResult { ok: true, rc: 0, sat: false, witness: 0 };
}
