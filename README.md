# k-workflow-context

K0946 · 事件上下文绑定 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CI 事件上下文绑定器，校验触发事件名（push/pull_request/workflow_dispatch/schedule）、非空引用与触发者，对外部 fork PR 自动降权为非信任上下文。

## 架构与安装

根门面 [`workflow_context.k`](workflow_context.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import workflow_context;`：

```sh
k add kense-labs/k-workflow-context --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](workflow_context.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：事件类型 × 分支引用 × fork 标志共 32 组上下文绑定校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
