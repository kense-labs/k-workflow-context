import std;
import workflow_context from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ei in 0..5 {
        for ri in 0..2 {
            for fk in 0..2 {
                let ev = if ei == 0 { "push" } else if ei == 1 { "pull_request" } else if ei == 2 { "workflow_dispatch" } else if ei == 3 { "schedule" } else { "bogus" };
                let rf = if ri == 1 { "refs/heads/main" } else { "" };
                let exp = ei < 4 && ri == 1;
                let want_tr = !(ei == 1 && fk == 1);
                let r = workflow_context::bind_context(ev, rf, "bot", fk == 1);
                let post = if exp { r.rc == 0 && r.event_id == ei + 1 && r.trusted == want_tr } else { r.rc > 0 && !r.trusted };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
