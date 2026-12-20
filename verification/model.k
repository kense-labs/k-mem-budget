import std;
import mem_budget from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for lim in 1..5 {
        let limit = lim * 16;
        for used_i in 0..4 {
            let used = used_i * 16;
            if used > limit { continue; }
            for req_i in 0..5 {
                let req = (req_i - 1) * 16;
                var b = mem_budget::Budget { limit: limit, used: used, peak: used, .. };
                let exp = req > 0 && req <= limit - used;
                let r = mem_budget::reserve_bytes(b, req);
                let post = if exp {
                    r.rc == 0 && b.used == used + req && r.remaining == limit - b.used && b.peak == b.used && mem_budget::release_bytes(b, req) == 0 && b.used == used
                } else {
                    r.rc > 0 && b.used == used && r.remaining == limit - used
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
