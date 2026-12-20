import std;
import graph_scc from "..";

fn main() {
    var adj: bool[64] = [false; 64];
    adj[0 * 8 + 1] = true; adj[1 * 8 + 0] = true; adj[1 * 8 + 2] = true;
    let r = graph_scc::components(adj[..], 3);
    assert(r.ok && r.scc_count == 2 && r.max_size == 2);

    let bad = graph_scc::components(adj[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_scc::scc_diagnostic(bad.rc) == "invalid graph vertex count");
    print("E2E OK");
}
