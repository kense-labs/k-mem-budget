import std;
import mem_budget from "..";

fn main() {
    var b = mem_budget::Budget { limit: 64, .. };
    let r1 = mem_budget::reserve_bytes(b, 40);
    assert(r1.ok && r1.used_after == 40 && r1.remaining == 24);
    let r2 = mem_budget::reserve_bytes(b, 24);
    assert(r2.ok && r2.used_after == 64 && r2.remaining == 0 && b.peak == 64);

    let over = mem_budget::reserve_bytes(b, 1);
    assert(!over.ok && over.rc == 2);
    assert(mem_budget::budget_diagnostic(over.rc) == "memory budget exceeded");
    assert(mem_budget::release_bytes(b, 70) == 3);

    var b2 = mem_budget::Budget { limit: 32, .. };
    assert(mem_budget::reserve_bytes(b2, 16).ok);
    assert(mem_budget::release_bytes(b2, 16) == 0 && b2.used == 0);
    assert(mem_budget::budget_diagnostic(99) == "release exceeds active usage");
    let e1 = mem_budget::reserve_bytes(b, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
