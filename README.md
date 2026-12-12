# k-collections-set

K 语言的哈希集合库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

拥有字符串键的哈希集合，支持插入、包含和删除，单键最长 127 字节。

## 使用

```k
import collections_set from "kense-labs/k-collections-set@main";
```

[实际接口](collections_set.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为三个小键的全部插入顺序，重复键和缺失删除。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
