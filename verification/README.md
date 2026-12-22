# 有限域契约验证

- 实现提交 `39d99fda446b60f4d112167cbd71c5b30a1cd7d8`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有符号 i64 加减乘及除法，按符号先检查边界，再执行运算。除法支持向零截断或要求整除。溢出、除零、精度不足分别报告并保留输出。未覆盖浮点、无符号或其他位宽。
- [独立判据及枚举](model.k) 生成 1056 个观察值，期望为真的有 681 个，为假的有 375 个。
- 输入边界为16 个含 i64 极值、平方根和符号边界的整数，两两组合四种运算。以 Python 任意精度整数离线计算 1024 项错误码和精确结果，逐项核对输出保留。端到端另测截断和全部有符号八位值的加乘。
- 契约文件 SHA-256 为 `8a84e7fbc514a97c2d9026d3f41d7252822e0a4276b8885ba34f659e059d1f1f`。

## 结果

```text
states: 2111 generated, 1056 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1055 Evaluate=1055
VERDICT: PASS
states: 2113 generated, 1057 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1056 Evaluate=1056
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `a > hi - b` 改为 `a >= hi - b` 后，第 508 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
