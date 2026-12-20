# k-frontend-vdom

K1349 · 虚拟文档差分 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

虚拟 DOM 树节点差分器，比较新旧节点的标签、键与属性哈希决定复用更新（patch）或整节点替换（replace）。

## 架构与安装

根门面 [`frontend_vdom.k`](frontend_vdom.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import frontend_vdom;`：

```sh
k add kense-labs/k-frontend-vdom --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](frontend_vdom.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：新旧节点标签、键、属性哈希与存活态共 48 组 VDOM 差分验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
