namespace workflow_context_core;

import std;

inline fn classify_event(ev: const u8[:]) -> i64 {
    if ev == "push" { return 1; }
    if ev == "pull_request" { return 2; }
    if ev == "workflow_dispatch" { return 3; }
    if ev == "schedule" { return 4; }
    return 0;
}
