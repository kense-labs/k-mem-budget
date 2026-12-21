# 有限域契约验证

- 实现提交 `40eb952814f051a6079a72fc74ae2a5485eeb655`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为内存预算跟踪器，强制单次预留与累计占用不超过硬上限，记录峰值并拒绝超额释放。
- [独立判据及枚举](model.k) 生成 65 个观察值，期望为真的有 19 个，为假的有 46 个。
- 输入边界为上限 16..64、初始占用 0..48、预留请求 -8..48 共 64 组预留与释放状态。
- 契约文件 SHA-256 为 `06e7895cfbfbbd4ad7a61cf735d5aa372432c16af7783b8b83496e6d6b4070b2`。

## 结果

```text
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
states: 131 generated, 66 distinct, 0 left on queue, depth 2
actions (times enabled): Done=65 Evaluate=65
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if bytes > b.limit - b.used {` 改为 `    if bytes >= b.limit - b.used {` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
