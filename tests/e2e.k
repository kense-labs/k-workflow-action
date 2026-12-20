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
    print("E2E OK");
}
