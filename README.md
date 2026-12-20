# k-column-optimizer

K0738 · 谓词下推 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

查询优化器谓词下推裁决器，校验谓词依赖列掩码是否完全包含于子算子输出列掩码且不跨 volatile 屏障。

## 架构与安装

根门面 [`column_optimizer.k`](column_optimizer.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_optimizer;`：

```sh
k add kense-labs/k-column-optimizer --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_optimizer.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：谓词列掩码 0..7、子算子列掩码 1..7 与 volatile 标志 0..1 共 48 组谓词下推。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
