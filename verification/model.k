import std;
import workflow_action from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ni in 0..2 {
        for ri in 0..4 {
            for ei in 0..2 {
                let nm = if ni == 1 { "act" } else { "" };
                let rt = if ri == 0 { "composite" } else if ri == 1 { "node20" } else if ri == 2 { "docker" } else { "node12" };
                let ep = if ei == 1 { "main.js" } else { "" };
                let exp = ni == 1 && ri < 3 && (ri == 0 || ei == 1);
                let r = workflow_action::load_action(nm, rt, ep);
                let post = if exp { r.rc == 0 && r.runtime_id == ri + 1 } else { r.rc > 0 && r.runtime_id == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
