import std;
import search_bm25 from "..";

fn main() {
    let r1 = search_bm25::score_document(2, 10, 10, 1, 10);
    let r2 = search_bm25::score_document(1, 10, 10, 1, 10);
    assert(r1.ok && r2.ok && r1.score > r2.score);
    let z = search_bm25::score_document(0, 10, 10, 1, 10);
    assert(z.ok && z.score == 0);

    let bad = search_bm25::score_document(1, 10, 10, 11, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(search_bm25::bm25_diagnostic(bad.rc) == "invalid BM25 corpus or document statistics");
    print("E2E OK");
}
