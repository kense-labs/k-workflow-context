namespace workflow_context;

import std;
import .internal.workflow_context_core;

struct RunContext {
    ok:       bool = false,
    rc:       i64  = 0,
    event_id: i64  = 0,
    trusted:  bool = false,
}

inline fn context_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_workflow_event"; }
    if rc == 2 { return "missing_ref_or_actor"; }
    return "unknown_error";
}

inline fn bind_context(event_name: const u8[:], git_ref: const u8[:], actor: const u8[:], is_fork: bool) -> RunContext {
    let ev_id = workflow_context_core::classify_event(event_name);
    if ev_id == 0 {
        return RunContext { ok: false, rc: 1, .. };
    }
    if git_ref.len == 0 || actor.len == 0 {
        return RunContext { ok: false, rc: 2, .. };
    }
    let trusted = !(ev_id == 2 && is_fork);
    return RunContext { ok: true, rc: 0, event_id: ev_id, trusted: trusted };
}
