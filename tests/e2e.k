import std;
import frontend_vdom from "..";

fn main() {
    let rep = frontend_vdom::diff_tree(1, 10, 5, 1, 11, 5);
    assert(rep.ok && rep.patch_op == 2 && !rep.reused);

    let bad = frontend_vdom::diff_tree(0, 1, 1, 1, 1, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(frontend_vdom::vdom_diagnostic(bad.rc) == "invalid_vnode_tag");

    let upd = frontend_vdom::diff_tree(1, 10, 5, 1, 10, 9);
    assert(upd.ok && upd.patch_op == 1 && upd.reused);
    print("E2E OK");
}
