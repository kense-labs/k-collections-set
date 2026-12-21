# 哈希集合接口草案

建议导入名为 `collections_set`。以下为讨论用伪签名，未承诺 K ABI。

```text
add(s, key) -> bool
has(s, key) -> bool
erase(s, key) -> bool
size(s) -> i64
is_empty(s) -> bool
clear(s)
toggle(s, key) -> bool
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 元素序列与操作，首个夹具使用「依次插入 a、a、b 并移除不存在的 c」 |
| 成功 | 返回查询结果和容器状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法操作不得破坏已有元素 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
