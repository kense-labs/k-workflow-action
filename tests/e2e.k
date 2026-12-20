import std;
import workflow_action from "..";

fn main() {
    let c = workflow_action::load_action("setup-k", "composite", "");
    assert(c.ok && c.runtime_id == 1);
    let n = workflow_action::load_action("lint", "node20", "dist/index.js");
    assert(n.ok && n.runtime_id == 2);

    let bad = workflow_action::load_action("lint", "node20", "");
    assert(!bad.ok && bad.rc == 3);
    assert(workflow_action::action_diagnostic(bad.rc) == "missing_runtime_entrypoint");
    assert(workflow_action::action_diagnostic(99) == "unknown_error");
    let e1 = workflow_action::load_action("", "composite", "");
    assert(!e1.ok && e1.rc == 1);
    let d = workflow_action::load_action("pkg", "docker", "Dockerfile");
    assert(d.ok && d.runtime_id == 3);
    let e2 = workflow_action::load_action("pkg", "unknown_rt", "x");
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
