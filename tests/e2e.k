import std;
import verify_z3 from "..";

fn main() {
    let s1 = verify_z3::check_sat(0, 5, 5, 10, false); // single point witness = 5
    assert(s1.ok && s1.sat && s1.witness == 5);
    let u = verify_z3::check_sat(0, 3, 4, 8, false);
    assert(u.ok && !u.sat);

    let to = verify_z3::check_sat(0, 5, 0, 5, true);
    assert(!to.ok && to.rc == 1 && !to.sat);
    assert(verify_z3::z3_diagnostic(to.rc) == "solver_timeout_fail_closed");
    assert(verify_z3::z3_diagnostic(2) == "invalid_interval_bounds");
    assert(verify_z3::z3_diagnostic(99) == "unknown_error");
    let e2 = verify_z3::check_sat(5, 1, 0, 10, false);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
