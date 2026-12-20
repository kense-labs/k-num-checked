# k-num-checked

K0163 · 溢出检查运算 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有符号 i64 加减乘及除法，按符号先检查边界，再执行运算。除法支持向零截断或要求整除。溢出、除零、精度不足分别报告并保留输出。未覆盖浮点、无符号或其他位宽。

## 架构与安装

公开接口与实现位于 [`num_checked.k`](num_checked.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_checked;`：

```sh
k add kense-labs/k-num-checked --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_checked.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：16 个含 i64 极值、平方根和符号边界的整数，两两组合四种运算。以 Python 任意精度整数离线计算 1024 项错误码和精确结果，逐项核对输出保留。端到端另测截断和全部有符号八位值的加乘。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
