# 有限域契约验证

- 实现提交 `d9c48f0ae7c5b9f4e9cd566ddbb3ecc3d6f7dfc4`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为SHA-256 增量更新和一次性摘要、十六进制输出。复用 kact 的纯 K 实现。
- [独立判据及枚举](model.k) 生成 132 个观察值，期望为真的有 66 个，为假的有 66 个。
- 输入边界为对 0..65 个字母 a 的消息按中点拆分，对照独立固化摘要，同时检查错误摘要被拒。
- 契约文件 SHA-256 为 `553f595d8b81f8a9069c89c5068c774fd3b762a371002bbea5d61ffdfb6cf9c4`。

## 结果

```text
states: 263 generated, 132 distinct, 0 left on queue, depth 2
actions (times enabled): Done=131 Evaluate=131
VERDICT: PASS
states: 265 generated, 133 distinct, 0 left on queue, depth 2
actions (times enabled): Done=132 Evaluate=132
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,` 改为 `        0x6a09e666, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
