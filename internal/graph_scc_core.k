namespace graph_scc_core;

import std;

inline fn closure(adj: const bool[:], n: i64, reach: bool[:]) {
    for i in 0..n {
        for j in 0..n { reach[i * 8 + j] = adj[i * 8 + j] || i == j; }
    }
    for k in 0..n {
        for i in 0..n {
            for j in 0..n {
                if reach[i * 8 + k] && reach[k * 8 + j] { reach[i * 8 + j] = true; }
            }
        }
    }
}
