# 有限域契约验证

- 实现提交 `50b8a665a7459481c947659b5e195b842bca44e7`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为整数定标 Okapi BM25 相关度打分器(k1=1.2, b=0.75)，校验文档数/文档频次/长度合法性，零词频严格返回 0 分。
- [独立判据及枚举](model.k) 生成 45 个观察值，期望为真的有 24 个，为假的有 21 个。
- 输入边界为词频 tf 0..3、文档频次 df 0..4、文档长度 1..3 与语料规模 N=3 共 48 组 BM25 打分。
- 契约文件 SHA-256 为 `d5eadc76e25af9cba552da0f567f0ad18ce088164eb4f64a35c3539844b89eae`。

## 结果

```text
states: 89 generated, 45 distinct, 0 left on queue, depth 2
actions (times enabled): Done=44 Evaluate=44
VERDICT: PASS
states: 91 generated, 46 distinct, 0 left on queue, depth 2
actions (times enabled): Done=45 Evaluate=45
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if tf == 0 { return Bm25Score { ok: true, rc: 0, score: 0 }; }` 改为 `    if tf == 0 { return Bm25Score { ok: true, rc: 0, score: 1 }; }` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
