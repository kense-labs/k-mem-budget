# k-mem-budget

K1004 · 内存预算跟踪 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

内存预算跟踪器，强制单次预留与累计占用不超过硬上限，记录峰值并拒绝超额释放。

## 架构与安装

根门面 [`mem_budget.k`](mem_budget.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import mem_budget;`：

```sh
k add kense-labs/k-mem-budget --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](mem_budget.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：上限 16..64、初始占用 0..48、预留请求 -8..48 共 64 组预留与释放状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
