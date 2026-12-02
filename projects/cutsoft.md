# CutSoft 路由说明

## 项目信息

- 路径：`/Users/zhouyijun/Desktop/qimao-web/cutsoft`
- Codex 项目：`cutsoft`
- 技术栈：Swift、SwiftUI、SQLite、FFmpeg、Swift Package Manager、Linux Worker。

## 权威指令

规划或编辑前，必须读取目标仓库根目录的 `AGENTS.md`，以及适用于目标文件的嵌套 `AGENTS.md`。这些文件是项目规则的权威来源；本文档只用于辅助路由。

## 路由提示

- 小型局部修复：在现有项目聊天中由一个智能体完成。
- 跨层功能：主智能体负责设计和集成；只有明确授权且写入范围互斥时才使用子智能体。
- 导出相关修改：范围和验证必须同时考虑 macOS 本地导出与 Linux Worker。
- 不得影响当前检出的独立任务：创建 CutSoft 工作树。
- 发布、版本记录、角标和 FFmpeg 计划命令需求：存在匹配的项目技能时优先使用。

## 验证入口

从以下文件读取当前命令和与修改范围对应的验证要求：

- `AGENTS.md`
- `CLAUDE.md`
- `docs/testing-harness.md`

不能因为这些文件存在就推断验证成功；只报告实际执行过的命令。

