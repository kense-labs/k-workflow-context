# 事件上下文绑定接口草案

建议导入名为 `workflow_context`。以下为讨论用伪签名，未承诺 K ABI。

```text
bind_context(input, options) -> Result
context_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 工作流与事件样本，首个夹具使用「为事件上下文绑定构造最小有效工作流与事件样本，调用 bind_context。对照组覆盖两个并行任务与一个失败步骤」 |
| 成功 | 返回执行计划或步骤事件，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。取消后不启动未派发的工作 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
