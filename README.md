# k-digest-sha2

K 语言的安全摘要接口库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SHA-256 增量更新和一次性摘要、十六进制输出。复用 kact 的纯 K 实现。

## 使用

```k
import digest_sha2 from "kense-labs/k-digest-sha2@main";
```

[实际接口](digest_sha2.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为对 0..65 个字母 a 的消息按中点拆分，对照独立固化摘要，同时检查错误摘要被拒。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
