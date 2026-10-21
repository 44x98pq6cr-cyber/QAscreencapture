# SnapNarrate · 新会话开发交接

2026-10-22。用户已批准UX2方案（设计提交3da4cde），[批准范围](ux/approval-20261022.md)。设计PR #1建议先合并到main，当前为draft，可合并但尚未执行。新聊天应打开**同一本地项目**：`/Users/snowyai/Documents/Codex/Test Phase App/QAscreencapture`。

本机根目录M0源码、project.yml、M0报告及SETUP.md改动尚未提交；它们不在设计PR/GitHub中。新云checkout或重新clone不能恢复这些本地文件。先检查git状态、保全改动，再建开发分支；不要reset/clean或盲目覆盖，不自动建worktree。

## 可复制prompt

```text
继续开发 SnapNarrate，使用当前同一本地仓库的团队架构。

先读取 AGENTS.md、docs/PROGRESS.md、docs/DEVELOPMENT-HANDOFF.md、docs/PLAN.md、docs/PRD.md、docs/UX.md、docs/ux/approval-20261022.md，以及本机 docs/qa/M0-report.md。检查 git 状态、当前分支、远端和 Xcode/SDK/签名/设备条件；保全所有本机未提交M0源码和SETUP.md改动。若设计PR #1已合并，从更新后的main建立开发分支；未合并则使用包含已批准设计3da4cde及批准记录的分支，不擅自merge。

UX2 / V1 Project First 已由我批准，不重新做UI方向访谈：品牌SnapNarrate，产品仅英文；Projects显示唯一当前项目和内联历史；底部Projects/Captures/Reports/Settings；中央＋气泡选择Screen recording或Screenshot + voice note；Captures/Reports默认All projects并可筛选。停止录制不结束项目；结束保留历史；分享取消、失败或未知不结束；原件与报告版本保护必须保留。

按 docs/PLAN.md 分工给仓库的 iOS、测试、UX与独立审查角色，明确文件边界并串行使用构建资源。先审查和补齐当前本机M0实现、静态构建及可运行的单元验证，再完成截图→语音备注→持久保存的一次＋10次真机gate。录屏单独做最小能力spike，核实iOS27系统授权、跨App/后台、停止与文件保存；不要把设计demo或浏览器模拟当成生产功能。

不要启动此前导致PosterBoard崩溃的模拟器。没有签名/真机的验证标NOT RUN，继续完成不依赖设备的必要代码与验证，并列明真机所需条件；不伪造PASS、不降低iOS27目标、不越过M0 gate直接开发整个App。gate通过后按批准UX逐切片实现与复核。不要自动merge、发布或上传TestFlight。

持续更新 docs/PROGRESS.md、对应QA证据和下一步，不在常规实现步骤反复要求确认。
```

UX批准是方案批准，U1–U4真人逐项结果未提供。M0/录屏/性能/系统分享等仍以真实证据为准。
