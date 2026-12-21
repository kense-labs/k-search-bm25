namespace search_bm25_core;

import std;

// Scaled x100 IDF approximation: 100 * (N - df + 1) / (df + 1) + 50
inline fn idf_x100(total_docs: i64, df: i64) -> i64 {
    return (100 * (total_docs - df + 1)) / (df + 1) + 50;
}

// k1 = 1.2 (120/100), b = 0.75 (75/100)
inline fn bm25_scaled(tf: i64, doc_len: i64, avg_dl: i64, idf: i64) -> i64 {
    let norm = 25 + (75 * doc_len) / avg_dl;
    let denom = tf * 100 + (120 * norm) / 100;
    return (idf * tf * 220) / denom;
}
