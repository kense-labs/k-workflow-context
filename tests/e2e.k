import std;
import workflow_context from "..";

fn main() {
    let p = workflow_context::bind_context("push", "refs/heads/main", "roy", false);
    assert(p.ok && p.event_id == 1 && p.trusted);

    let fork_pr = workflow_context::bind_context("pull_request", "refs/pull/1/merge", "ext", true);
    assert(fork_pr.ok && fork_pr.event_id == 2 && !fork_pr.trusted);

    let bad = workflow_context::bind_context("unknown", "refs/heads/main", "roy", false);
    assert(!bad.ok && bad.rc == 1);
    assert(workflow_context::context_diagnostic(bad.rc) == "unsupported_workflow_event");
    assert(workflow_context::context_diagnostic(2) == "missing_ref_or_actor");
    assert(workflow_context::context_diagnostic(99) == "unknown_error");
    let e2 = workflow_context::bind_context("push", "", "roy", false);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
