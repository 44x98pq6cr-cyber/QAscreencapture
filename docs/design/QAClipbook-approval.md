# QAClipbook 设计与 UX 审批备注

2026-10-21（Australia/Melbourne），当前阶段：**视觉基线已认可；正式 UX 待审批**。

## 用户本轮确认

用户查看 QAClipbook UI v2 后回复：“好，先把ui上传到仓库和添加进备注。正式开发前可以使用我们team构架来做ux了。需要一个完整的ux审批和测试流程，确保ux逻辑正确，体验优秀”。

据此记录：

- 认可 v2 的视觉方向：公开名称 QAClipbook，白／近黑／亮黄，明确按钮主次，首页原创简笔画。
- 授权上传 UI 到现有 QAscreencapture 仓库，并由现有团队准备完整 UX 方案、独立审查与测试流程。
- 视觉认可不等于正式导航、业务流程、系统能力、可用性测试或真机 gate 已通过。
- 正式 P0 业务开发需完成 UX 方案审批，同时通过既有 M0 真机 gate；本轮只做 UX 设计、原型与审查准备。

## 已交付视觉基线

[用户偏好与来源](QAClipbook-brief.md) · [设计规格](../DESIGN.md) · [静态验证](../qa/QAClipbook-v2-report.md) · [源码指纹](../qa/QAClipbook-v2-source-manifest.json)。

预览：[浅色总览](../../DesignPreview/Outputs/qa-clipbook-v2/QAClipbook-v2-light.png)、[深色总览](../../DesignPreview/Outputs/qa-clipbook-v2/QAClipbook-v2-dark.png)。工程见 [DesignPreview](../../DesignPreview/README.md)。

iOS generic 静态编译 PASS；图片为 macOS 离屏研究。真机、中文运行时、Dynamic Type 和 VoiceOver 均 NOT RUN。本轮继续不启动模拟器。

## 上传范围

上传分支承载 UI 源码、设计资产、预览、技能及许可、设计/UX 文档。根目录 M0 App 的本地实现及其未提交修改不混入此次 UI 上传；M0 的实际历史测试与真机限制仍以本地报告为准。设计工程与 M0 生产切片独立。

当前 demo 的四个展示入口不是正式导航审批。正式 UX 以 Scope 原定 Projects｜Sessions｜Settings 为起点，完整审查入口见 `docs/ux/approval.md`（由本轮团队补齐）。
