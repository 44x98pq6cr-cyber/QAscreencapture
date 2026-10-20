---
name: feature
description: 实现或修复已授权的 BugNote 里程碑切片；协调 iOS、测试、审查与 QA，并记录实际证据。
---

# BugNote 切片交付
从用户消息取得切片 ID，例如 `$feature M0`；不要使用 Claude 专用 $ARGUMENTS 展开。
1. 读 AGENTS.md、docs/PLAN.md、docs/PROGRESS.md、相关 PRD/UX 和 scope 章节。核对当前授权及前序 gate。
2. 运行 `bash scripts/verify.sh --doctor` 识别 Mac/Xcode/SDK/工程状态。Linux 可写代码/准备测试，iOS 结果必须 NOT RUN。
3. 按需派 ios_engineer；给它 AC、输入路径、允许修改文件、构建资源和完成条件。小改动可以由主会话直接完成。
4. 派 test_engineer 补有意义的测试；构建与模拟器串行。只读 code_reviewer 可与独立文档工作并行。
5. qa_verifier 验证本切片真实行为；界面改动需要时由 ui_designer 对真实截图评审。硬件步骤用真机表，不能代填结果。
6. 修复实际问题并重跑受影响验证；连续两轮无效时重做根因分析，必要时独立审查，不要求切换 Claude 模型。
7. 记录 AC→测试/步骤→结果→证据。PASS、FAIL、NOT RUN、BLOCKED、SKIPPED 分开；不以零测试或文件存在代替通过。
8. 更新 PROGRESS 和相关 DECISIONS。M0 未实际通过一次+10次真机流程前，停止于 M0 gate，不展开完整 UI 或 P2。
9. 只有用户要求 Git 交付时才按授权处理 commit/PR；不自动 push/merge/publish。当前无首个提交时不能假定 main 存在。

报告：改动、命令/结果、证据路径、限制与下一步。不需要每一步例行确认；确实缺少外部条件时完成独立工作再说明。
