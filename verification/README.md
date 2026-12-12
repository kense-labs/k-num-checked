# 有限域契约验证

- 实现提交 `9971c785ecad958bb1db80049fc7838b418b9c09`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有符号 i64 加减乘及除法，按符号先检查边界，再执行运算。除法支持向零截断或要求整除。溢出、除零、精度不足分别报告并保留输出。未覆盖浮点、无符号或其他位宽。
- [独立判据及枚举](model.k) 生成 1024 个观察值，期望为真的有 649 个，为假的有 375 个。
- 输入边界为16 个含 i64 极值、平方根和符号边界的整数，两两组合四种运算。以 Python 任意精度整数离线计算 1024 项错误码和精确结果，逐项核对输出保留。端到端另测截断和全部有符号八位值的加乘。
- 契约文件 SHA-256 为 `a1e0174904f1e22c86b8719b7448bef89543f7a3f5b01e6d29ce1fba3d919dd7`。

## 结果

```text
states: 2047 generated, 1024 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1023 Evaluate=1023
VERDICT: PASS
states: 2049 generated, 1025 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1024 Evaluate=1024
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `a > hi - b` 改为 `a >= hi - b` 后，第 508 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
