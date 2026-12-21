namespace graph_scc;

import std;
import .internal.graph_scc_core;

struct SccReport {
    ok:        bool = false,
    rc:        i64  = 0,
    scc_count: i64  = 0,
    max_size:  i64  = 0,
}

inline fn scc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid graph vertex count";
}

inline fn components(adj: const bool[:], n: i64) -> SccReport {
    if n <= 0 || n > 8 || adj.len < 64 {
        return SccReport { ok: false, rc: 1, scc_count: 0, max_size: 0 };
    }
    var reach: bool[64] = [false; 64];
    graph_scc_core::closure(adj, n, reach[..]);
    var seen: bool[8] = [false; 8];
    var sccs: i64     = 0;
    var best: i64     = 0;
    for i in 0..n {
        if seen[i] { continue; }
        var sz: i64 = 0;
        for j in 0..n {
            if !seen[j] {
                if reach[i * 8 + j] && reach[j * 8 + i] {
                    seen[j] = true;
                    sz += 1;
                }
            }
        }
        sccs += 1;
        if sz > best { best = sz; }
    }
    return SccReport { ok: true, rc: 0, scc_count: sccs, max_size: best };
}
