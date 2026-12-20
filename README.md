# k-digest-sha2

K0301 · 安全摘要接口 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SHA-256 增量更新和一次性摘要、十六进制输出。复用 kact 的纯 K 实现。

## 架构与安装

公开接口与实现位于 [`digest_sha2.k`](digest_sha2.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import digest_sha2;`：

```sh
k add kense-labs/k-digest-sha2 --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](digest_sha2.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：对 0..65 个字母 a 的消息按中点拆分，对照独立固化摘要，同时检查错误摘要被拒。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
