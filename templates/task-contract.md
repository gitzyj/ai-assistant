# 任务契约

```yaml
goal: <一个可观察的结果>
project: <已注册的项目标识>
scope:
  - <必须涉及的范围>
out_of_scope:
  - <明确排除的范围>
acceptance:
  - <可观察行为或测试>
roles:
  product: <跳过|需要>
  design: <跳过|按需|需要>
  engineering: <需要>
  review: <跳过|需要>
  qa: <简化|需要>
execution:
  mode: <investigate|execute|autonomous|isolated>
  subagents: <not-authorized|authorized>
git:
  commit: false
  push: false
```

保持契约简短。角色字段描述任务需要经过哪些质量关口，不代表必须启动相同数量的独立智能体。只有字段会改变实现或授权边界时才添加。

