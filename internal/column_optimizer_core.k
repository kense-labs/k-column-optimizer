namespace column_optimizer_core;

import std;

inline fn subset_mask(sub: i64, sup: i64) -> bool {
    return (sub & sup) == sub;
}
