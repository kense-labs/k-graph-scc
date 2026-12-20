import std;
import graph_scc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for e01 in 0..2 {
        for e10 in 0..2 {
            for e12 in 0..2 {
                for n_ok in 0..2 {
                    var adj: bool[64] = [false; 64];
                    if e01 == 1 { adj[0 * 8 + 1] = true; }
                    if e10 == 1 { adj[1 * 8 + 0] = true; }
                    if e12 == 1 { adj[1 * 8 + 2] = true; }
                    let n = if n_ok == 1 { 3 } else { 0 };
                    let exp = n_ok == 1;
                    let pair01 = e01 == 1 && e10 == 1;
                    let wscc = if pair01 { 2 } else { 3 };
                    let wmax = if pair01 { 2 } else { 1 };
                    let r = graph_scc::components(adj[..], n);
                    let post = if exp { r.rc == 0 && r.scc_count == wscc && r.max_size == wmax } else { r.rc > 0 && r.scc_count == 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
