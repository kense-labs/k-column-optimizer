# 谓词下推接口草案

建议导入名为 `column_optimizer`。以下为讨论用伪签名，未承诺 K ABI。

```text
push_predicate(input, options) -> Result
optimizer_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 列与类型说明，首个夹具使用「为谓词下推构造最小有效列与类型说明，调用 push_predicate。对照组覆盖空列、缺失值及重复键」 |
| 成功 | 返回列批次或计算结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。不兼容类型不得静默截断 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
