import std;
import verify_z3 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ah in 0..3 {
        for bl in 0..4 {
            for to_i in 0..2 {
                let to = to_i == 1;
                let exp = !to;
                let lo = if bl > 0 { bl } else { 0 };
                let hi = if ah < 3 { ah } else { 3 };
                let want_sat = !to && lo <= hi;
                let r = verify_z3::check_sat(0, ah, bl, 3, to);
                let post = if exp {
                    r.rc == 0 && r.sat == want_sat && (!want_sat || (r.witness >= 0 && r.witness <= ah && r.witness >= bl && r.witness <= 3))
                } else {
                    r.rc == 1 && !r.sat
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
