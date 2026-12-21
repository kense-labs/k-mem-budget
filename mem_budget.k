namespace mem_budget;

import std;
import .internal.mem_budget_core;

struct Budget {
    limit:        i64 = 64,
    used:         i64 = 0,
    peak:         i64 = 0,
    reservations: i64 = 0,
}

struct ReserveResult {
    ok:         bool = false,
    rc:         i64  = 0,
    used_after: i64  = 0,
    remaining:  i64  = 0,
}

inline fn budget_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid budget or request bytes"; }
    if rc == 2 { return "memory budget exceeded"; }
    return "release exceeds active usage";
}

inline fn reserve_bytes(b: Budget&, bytes: i64) -> ReserveResult {
    if b.limit <= 0 || b.used < 0 || b.used > b.limit || bytes <= 0 {
        return ReserveResult { ok: false, rc: 1, used_after: b.used, remaining: mem_budget_core::headroom(b.limit, b.used) };
    }
    if bytes > b.limit - b.used {
        return ReserveResult { ok: false, rc: 2, used_after: b.used, remaining: mem_budget_core::headroom(b.limit, b.used) };
    }
    b.used += bytes;
    b.peak = max(b.peak, b.used);
    b.reservations += 1;
    return ReserveResult { ok: true, rc: 0, used_after: b.used, remaining: mem_budget_core::headroom(b.limit, b.used) };
}

inline fn release_bytes(b: Budget&, bytes: i64) -> i64 {
    if bytes <= 0 { return 1; }
    if bytes > b.used { return 3; }
    b.used -= bytes;
    return 0;
}
