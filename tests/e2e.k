import std;
import column_optimizer from "..";

fn main() {
    let r1 = column_optimizer::push_predicate(3, 7, false);
    assert(r1.ok && r1.pushed && r1.remaining_mask == 0);
    let r2 = column_optimizer::push_predicate(6, 3, false);
    assert(r2.ok && !r2.pushed && r2.remaining_mask == 6);

    let bad = column_optimizer::push_predicate(0, 7, false);
    assert(!bad.ok && bad.rc == 1);
    assert(column_optimizer::optimizer_diagnostic(bad.rc) == "empty predicate or child column mask");
    print("E2E OK");
}
