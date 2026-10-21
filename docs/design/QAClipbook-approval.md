> **历史记录（Git a3bf5e0）：现品牌为 SnapNarrate，用户已选 V1 Project First，见 [UX2当前入口](../ux/approval.md)。以下v2/v3认可不代表本版完整交互或设备能力批准。**

> **最新：色彩与品牌偏好保留，旧结构/按钮方案被用户要求简化；正式UX未批准。** 目前仅一当前测试＋历史，首页直接结束，见 [UX1反馈](../ux/revision-02.md)。以下认可记录为当时视觉方向，不等于新版界面审批。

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

当前 UI v3 与 UX1 已按最新反馈改为唯一当前测试＋历史，首页固定添加和结束；旧四入口及 Projects｜Sessions｜Settings 不再作为正式方案。见 [当前浅色图](../../DesignPreview/Outputs/qa-clipbook-v3/QAClipbook-v3-light.png)、[v3验证](../qa/QAClipbook-v3-report.md)与[UX审批](../ux/approval.md)。

## GitHub 记录

UI 基线提交 `44f41d097564111782ae71a3a3921b5f38e107bb` 已推送到 `codex/qaclipbook-ui-ux-review`，见 [PR #1](https://github.com/44x98pq6cr-cyber/QAscreencapture/pull/1)。PR 尚未合并；完整 UX 材料在同一审查分支追加；旧 UX0 模型26项与浏览器8组仅属历史；新版39项模型、浏览器限定路径与静态编译见 UX1 执行报告，40条正式实现案例仍 NOT RUN。

真人可用性安排：用户已明确选择“先由我走核心任务，后续再扩展受测者”。真人任务与最终 UX 批准仍待实际执行，不因选择了安排就记 PASS。
