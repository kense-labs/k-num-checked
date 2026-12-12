# k-num-checked

K0163 · 溢出检查运算 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有符号 i64 加减乘及除法，按符号先检查边界，再执行运算。除法支持向零截断或要求整除。溢出、除零、精度不足分别报告并保留输出。未覆盖浮点、无符号或其他位宽。

## 使用与验证

在消费项目运行 `k add kense-labs/k-num-checked` 和 `k lock`，然后在源码中使用 `import num_checked;`。

[实现](num_checked.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

16 个含 i64 极值、平方根和符号边界的整数，两两组合四种运算。以 Python 任意精度整数离线计算 1024 项错误码和精确结果，逐项核对输出保留。端到端另测截断和全部有符号八位值的加乘。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
