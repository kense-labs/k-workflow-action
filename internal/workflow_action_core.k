namespace workflow_action_core;

import std;

inline fn classify_runtime(rt: const u8[:]) -> i64 {
    if rt == "composite" { return 1; }
    if rt == "node20" { return 2; }
    if rt == "docker" { return 3; }
    return 0;
}
