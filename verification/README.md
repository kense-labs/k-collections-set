# 有限域契约验证

- 实现提交 `a7d8ab8405d60454fdcf2daac7467183c1349105`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为拥有字符串键的哈希集合，支持插入、包含和删除，单键最长 127 字节。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 12 个，为假的有 15 个。
- 输入边界为三个小键的全部插入顺序，重复键和缺失删除。
- 契约文件 SHA-256 为 `6ea77e3e5c37387a93d54a567e63f808de0a4f8b84ace7a8ee8a4f2bae145b3d`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `fn add(s: Set&, key: const u8[:]) -> bool { if key.len > 127 { return false; } let k: u8[..127] = key; return insert(s.items, k, true); }` 改为 `fn add(s: Set&, key: const u8[:]) -> bool { if key.len > 127 { return false; } let k: u8[..127] = key; return !insert(s.items, k, true); }` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
