# k-search-bm25

K0703 · 文本相关度 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

整数定标 Okapi BM25 相关度打分器(k1=1.2, b=0.75)，校验文档数/文档频次/长度合法性，零词频严格返回 0 分。

## 架构与安装

根门面 [`search_bm25.k`](search_bm25.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import search_bm25;`：

```sh
k add kense-labs/k-search-bm25 --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](search_bm25.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：词频 tf 0..3、文档频次 df 0..4、文档长度 1..3 与语料规模 N=3 共 48 组 BM25 打分。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
