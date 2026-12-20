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
    assert(frontend_vdom::vdom_diagnostic(0) == "ok");
    assert(frontend_vdom::vdom_diagnostic(1) == "invalid_vnode_tag");
    assert(frontend_vdom::vdom_diagnostic(99) == "unknown_error");
    let cov_noop = frontend_vdom::diff_tree(1, 10, 5, 1, 10, 5);
    assert(cov_noop.ok && cov_noop.patch_op == 0 && cov_noop.reused);
    print("E2E OK");
}
