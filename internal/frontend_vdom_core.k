namespace frontend_vdom_core;

// patch_op: 0=noop, 1=update_props, 2=replace_node
inline fn same_identity(t1: i64, k1: i64, t2: i64, k2: i64) -> bool {
    return t1 == t2 && k1 == k2;
}
