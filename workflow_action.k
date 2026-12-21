namespace workflow_action;

import std;
import .internal.workflow_action_core;

struct ActionSpec {
    ok:         bool = false,
    rc:         i64  = 0,
    runtime_id: i64  = 0,
}

inline fn action_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_action_name"; }
    if rc == 2 { return "unsupported_action_runtime"; }
    if rc == 3 { return "missing_runtime_entrypoint"; }
    return "unknown_error";
}

inline fn load_action(name: const u8[:], runtime: const u8[:], entrypoint: const u8[:]) -> ActionSpec {
    if name.len == 0 {
        return ActionSpec { ok: false, rc: 1, .. };
    }
    let rt_id = workflow_action_core::classify_runtime(runtime);
    if rt_id == 0 {
        return ActionSpec { ok: false, rc: 2, .. };
    }
    if rt_id != 1 && entrypoint.len == 0 {
        return ActionSpec { ok: false, rc: 3, .. };
    }
    return ActionSpec { ok: true, rc: 0, runtime_id: rt_id };
}
