import std;
import search_bm25 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tf in 0..3 {
        for df in 0..5 {
            for dl in 0..3 {
                let n: i64 = 3;
                let exp = dl > 0 && df <= n;
                var wsc: i64 = 0;
                if exp && tf > 0 {
                    let idf = (100 * (n - df + 1)) / (df + 1) + 50;
                    let norm = 25 + (75 * dl) / 2;
                    let denom = tf * 100 + (120 * norm) / 100;
                    wsc = (idf * tf * 220) / denom;
                }
                let r = search_bm25::score_document(tf, dl, 2, df, n);
                let post = if exp { r.rc == 0 && r.score == wsc } else { r.rc > 0 && r.score == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
