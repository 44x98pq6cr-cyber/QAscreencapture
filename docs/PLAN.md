# BugNote 里程碑与团队分工

这是团队搭建时整理的执行计划，不是实现完成证明。T0 已完成，用户后续已授权本地 M0；实际实现、测试与尚未通过的真机 gate 见 PROGRESS.md。

| 切片 | 内容 | 主责及审查 | 完成条件 |
| --- | --- | --- | --- |
| T0 | Codex 团队、skills、文档、验证入口 | 主会话 | 配置可读、检查通过、限制记录 |
| UX0 | 用户另行授权的正式开发前 UX 架构、可点击原型、独立审查、测试与用户审批 | ux_architect / ui_designer / test_engineer / spec_critic / 主会话 | [UX 审批入口](ux/approval.md)；不替代 M0 真机 gate，不实施 M1/M2 |
| M0.1 | 检查 Mac/SDK；最小 SwiftUI、Intent、App Group viewer | ios-engineer / code-reviewer | AC-M0-01；工程和签名真实可用 |
| M0.2 | 原子 inbox、幂等、原文保存、重启恢复 | ios-engineer / test-engineer | AC-M0-02–05；失败路径有测试 |
| M0.3 | Shortcut 顺序、触发设置、实际前后台与 10 次可靠性 | ux-architect / qa-verifier | AC-M0-06–08；真机记录 |
| M1 | 数据、项目/会话、Quick Capture、Share Extension、导入/编辑 | ios-engineer / test-engineer / QA | 50 次导入+重启无丢失、重复、错配 |
| M2 | 非破坏标注、双语 A4/Letter PDF、分享 | UI / iOS / tests / QA | 50 issue PDF 完整、无截断、内存受控 |
| M3 | 可选 P1 AI 与 locale/availability | iOS / tests / spec-critic | 不依赖 AI 的 P0 全流程仍成立 |
| M4 | 本地化、无障碍、隐私、性能、签名和 TestFlight | 全队按需 | scope §10 P0 + 性能真机证据 |
| M5 | P2 连续捕获实验 | 单独再授权 | P0 稳定后单独研究，不阻塞 M4 |

M3 保留原 scope 编号；若 AI 尚不可用，可按 scope 的可选性质先做 M4，不以 P1 阻塞 P0。
M0 中只做可行性所需的临时 UI。用户后续单独授权并认可独立 QAClipbook UI v2，同时要求正式开发前完成 UX0；该顺序例外不改变 M0 真机 gate 或自动授权 M1/M2。正式开发准入见 docs/ux/approval.md。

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

## UX1 修订（优先于 UX0）

用户实际反馈退回旧UX0，并用两轮问答确定单一当前测试＋历史及首页直接结束。UX架构、SwiftUI设计、可点击原型并行修订，独立QA复核新版；旧模型/浏览器通过数不继承。先交付可清楚走通的首页→捕获/取消→首页结束→历史流程，再由用户复测，仍不绕过M0真机gate。详见 docs/ux/revision-02.md。

## UX2 当前修订（2026-10-22）

按用户选定的 SnapNarrate / Project First 完成四页设计、加号气泡选择、项目筛选及两步可跳过英文引导。UI designer 写独立可点击原型，UX architect 写8项AC/状态/审批，test engineer独立模型与风险审查，主会话整合可见浏览器证据。已有本机M0工作区保持不动；真实录屏及签名/真机另作能力gate。UI参考已选定，不重做视觉方向投票，仍须复测新流程。
