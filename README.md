# k-collections-set

K0081 · 哈希集合 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

拥有字符串键的哈希集合，支持插入、包含和删除，单键最长 127 字节。

## 架构与安装

公开接口与实现位于 [`collections_set.k`](collections_set.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_set;`：

```sh
k add kense-labs/k-collections-set --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_set.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：三个小键的全部插入顺序，重复键和缺失删除。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
