namespace mem_budget_core;

import std;

inline fn headroom(limit: i64, used: i64) -> i64 {
    if used >= limit { return 0; }
    return limit - used;
}
