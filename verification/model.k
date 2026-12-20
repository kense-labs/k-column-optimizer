import std;
import column_optimizer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pc in 0..4 {
        for cc in 0..4 {
            for vol in 0..2 {
                let exp = pc > 0 && cc > 0;
                let wp = exp && vol == 0 && (pc & cc) == pc;
                let r = column_optimizer::push_predicate(pc, cc, vol == 1);
                let post = if exp {
                    r.rc == 0 && r.pushed == wp && r.remaining_mask == (if wp { 0 } else { pc })
                } else {
                    r.rc > 0 && !r.pushed
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
