namespace frontend_vdom;

import std;
import .internal.frontend_vdom_core;

struct DiffPatch {
    ok:       bool = false,
    rc:       i64  = 0,
    patch_op: i64  = 0,
    reused:   bool = false,
}

inline fn vdom_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_vnode_tag"; }
    return "unknown_error";
}

inline fn diff_tree(old_tag: i64, old_key: i64, old_props: i64, new_tag: i64, new_key: i64, new_props: i64) -> DiffPatch {
    if old_tag <= 0 || new_tag <= 0 || old_key < 0 || new_key < 0 {
        return DiffPatch { ok: false, rc: 1, .. };
    }
    if old_tag != new_tag || old_key != new_key {
        return DiffPatch { ok: true, rc: 0, patch_op: 2, reused: false };
    }
    if old_props != new_props {
        return DiffPatch { ok: true, rc: 0, patch_op: 1, reused: true };
    }
    return DiffPatch { ok: true, rc: 0, patch_op: 0, reused: true };
}
