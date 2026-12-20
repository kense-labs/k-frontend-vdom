import std;
import frontend_vdom from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ot in 0..3 {
        for nt in 1..3 {
            for nk in 0..2 {
                for np in 0..2 {
                    let exp = ot > 0 && nt > 0;
                    let r = frontend_vdom::diff_tree(ot, 0, 1, nt, nk, np);
                    let same = ot == nt && 0 == nk;
                    let eop = if !same { 2 } else if 1 != np { 1 } else { 0 };
                    let post = if exp {
                        r.rc == 0 && r.patch_op == eop && r.reused == same
                    } else {
                        r.rc == 1 && !r.reused
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
