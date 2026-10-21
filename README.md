# QAClipbook · Codex iOS Team

原生 Swift 6 / SwiftUI / iOS 27+ 的截图与语音 Bug 报告工具，原名 BugNote。

本次仓库交付：Codex 团队、**QAClipbook UI v3 / UX1** 独立设计工程，以及正式开发前的 UX 审批／测试资料。视觉方向为白、近黑、亮黄及原创简笔画。新版按反馈改成单一当前测试＋历史，首页直接结束、结束保留整轮历史，分享取消或失败不结束；待用户复测批准。

根目录 M0 App 的实现与测试存在于本机未提交工作区，**未混入本次 UI／UX 上传**。不能从此 PR 重现该本地 M0 测试；真机 gate 仍 NOT RUN，M1–M5 未开始。独立 UI demo 与 UX 原型使用样例数据，不代表完整功能已实现。

## 从这里开始

1. [设计与审批备注](docs/design/QAClipbook-approval.md)：视觉已认可，正式 UX 待批；[当前进度](docs/PROGRESS.md)。
2. [UI v3](DesignPreview/README.md)：六屏浅深预览、结束三选和历史和独立 Xcode 工程；打开 `DesignPreview/BugNoteUIDemo.xcodeproj`，scheme `BugNoteUIDemo`。
3. [UX 审批入口](docs/ux/approval.md)：完整旅程、可点击流程原型、测试矩阵、独立审查与用户审批单。
4. [团队与职责](docs/TEAM.md)：根 `AGENTS.md` 是团队入口；[PLAN](docs/PLAN.md) 定义里程碑和准入条件。

## 团队资产与验证

- 7 个角色：需求审查、UX、UI、iOS、测试、代码审查、QA，按需委派。
- 6 个核心 skills：spec、feature、grilling、apple-capabilities、release-gate、testflight。
- 2 个视觉 skills：frontend-design、swiftui-pro；固定来源和许可见 [brief](docs/design/QAClipbook-brief.md)。
- [原始 scope](docs/SCOPE.md)、[PRD 索引](docs/PRD.md)、[M0 真机检查表](docs/qa/M0-device-checklist.md)。

```sh
python3 scripts/validate-team.py
python3 -m unittest discover -s scripts/tests -v
node scripts/check-ux-prototype.mjs
```

Python 需要 3.11+。团队／模型检查不证明 iOS 成功。UI 静态编译与 macOS 离屏检查见 [v3 报告](docs/qa/QAClipbook-v3-report.md)；离屏图片不是 iOS 截图。真机、VoiceOver、Dynamic Type、中文运行时等未运行项仍明确保留。

本次使用 review 分支与 PR，不自动合并、发布或上传 TestFlight。
