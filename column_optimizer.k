namespace column_optimizer;

import std;
import .internal.column_optimizer_core;

struct PushDecision {
    ok:             bool = false,
    rc:             i64  = 0,
    pushed:         bool = false,
    remaining_mask: i64  = 0,
}

inline fn optimizer_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty predicate or child column mask";
}

inline fn push_predicate(pred_cols: i64, child_cols: i64, volatile: bool) -> PushDecision {
    if pred_cols <= 0 || child_cols <= 0 {
        return PushDecision { ok: false, rc: 1, pushed: false, remaining_mask: pred_cols };
    }
    let can_push = !volatile && column_optimizer_core::subset_mask(pred_cols, child_cols);
    return PushDecision {
        ok:             true,
        rc:             0,
        pushed:         can_push,
        remaining_mask: if can_push { 0 } else { pred_cols },
    };
}
