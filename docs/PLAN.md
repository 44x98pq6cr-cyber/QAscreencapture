# BugNote 里程碑与团队分工

这是团队搭建时整理的初始执行计划，不是实现完成证明。本轮只有 T0 被授权执行。

| 切片 | 内容 | 主责及审查 | 完成条件 |
| --- | --- | --- | --- |
| T0 | Codex 团队、skills、文档、验证入口 | 主会话 | 配置可读、检查通过、限制记录 |
| M0.1 | 检查 Mac/SDK；最小 SwiftUI、Intent、App Group viewer | ios-engineer / code-reviewer | AC-M0-01；工程和签名真实可用 |
| M0.2 | 原子 inbox、幂等、原文保存、重启恢复 | ios-engineer / test-engineer | AC-M0-02–05；失败路径有测试 |
| M0.3 | Shortcut 顺序、触发设置、实际前后台与 10 次可靠性 | ux-architect / qa-verifier | AC-M0-06–08；真机记录 |
| M1 | 数据、项目/会话、Quick Capture、Share Extension、导入/编辑 | ios-engineer / test-engineer / QA | 50 次导入+重启无丢失、重复、错配 |
| M2 | 非破坏标注、双语 A4/Letter PDF、分享 | UI / iOS / tests / QA | 50 issue PDF 完整、无截断、内存受控 |
| M3 | 可选 P1 AI 与 locale/availability | iOS / tests / spec-critic | 不依赖 AI 的 P0 全流程仍成立 |
| M4 | 本地化、无障碍、隐私、性能、签名和 TestFlight | 全队按需 | scope §10 P0 + 性能真机证据 |
| M5 | P2 连续捕获实验 | 单独再授权 | P0 稳定后单独研究，不阻塞 M4 |

M3 保留原 scope 编号；若 AI 尚不可用，可按 scope 的可选性质先做 M4，不以 P1 阻塞 P0。
M0 中只做可行性所需的临时 UI；正式视觉方向和系统在 M0 gate 后进行，不要求先选 3 套精致界面。

## M0 gate
完成一次真实跨 App 捕获，再完成 10 次可靠性测试，记录系统 UI、返回行为、取消和 fallback。
缺失 Xcode/SDK、签名或真机时，gate 标 BLOCKED/NOT RUN。可以准备代码/测试/说明，但不能把模拟或静态审查当作 gate 通过。

## 派工模板
```text
角色：ios_engineer
切片：M0.2；AC：AC-M0-02…05
先读：AGENTS.md、docs/PRD.md、docs/SCOPE.md §7–8、docs/PROGRESS.md
输入：现有工程和 M0.1 结果
写入范围：本次指定的 CaptureInbox 实现文件；禁止改其他 agent 的文件
构建资源：主会话明确是否可用；无资源时准备测试并交还
交付：改动、AC 对照、实际命令/结果、未运行项、阻塞
不要 commit/push/merge；不要扩大到 M1 UI 或 P1/P2。
```
