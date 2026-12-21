namespace search_bm25;

import std;
import .internal.search_bm25_core;

struct Bm25Score {
    ok:    bool = false,
    rc:    i64  = 0,
    score: i64  = 0,
}

inline fn bm25_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid BM25 corpus or document statistics";
}

inline fn score_document(tf: i64, doc_len: i64, avg_dl: i64, df: i64, total_docs: i64) -> Bm25Score {
    if tf < 0 || doc_len <= 0 || avg_dl <= 0 || total_docs <= 0 || df < 0 || df > total_docs {
        return Bm25Score { ok: false, rc: 1, score: 0 };
    }
    if tf == 0 { return Bm25Score { ok: true, rc: 0, score: 0 }; }
    let idf = search_bm25_core::idf_x100(total_docs, df);
    let sc = search_bm25_core::bm25_scaled(tf, doc_len, avg_dl, idf);
    return Bm25Score { ok: true, rc: 0, score: sc };
}
