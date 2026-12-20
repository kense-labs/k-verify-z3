# k-verify-z3

K0870 · 求解器绑定 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有界整数区间约束可满足性求解器，对交集约束 [a_lo, a_hi] ∩ [b_lo, b_hi] 给出 sat/unsat 见证解，求解超时绝不视为可满足。

## 架构与安装

根门面 [`verify_z3.k`](verify_z3.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import verify_z3;`：

```sh
k add kense-labs/k-verify-z3 --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](verify_z3.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两个整数区间端点组合与超时标志共 48 组可满足性判定。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
