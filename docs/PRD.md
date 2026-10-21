# BugNote 需求索引

唯一完整产品范围是 [SCOPE.md](SCOPE.md)，保留上传内容原文。本文件提供任务拆分索引，不代替或删减原文。

| 主题 | Scope 章节 | 约束 |
| --- | --- | --- |
| 用户、目标与平台 | §1–3 | iPhone / iOS 27+ / Swift 6 / SwiftUI / 本地优先 |
| 用户旅程与界面 | §4–5 | 截图先于听写；系统控制前后台；不承诺悬浮窗 |
| P0 功能 | §6 F01–F07、§10 | 项目/会话、捕获、语音、问题、标注、PDF、可靠性 |
| 性能与数据安全 | §7–8 | P0 release blocker；指标是实测目标，不是保证 |
| 可选 AI | §6 F08–F09、§9 | P1，用户确认建议，核心离线可用 |
| 屏幕持续捕获 | §6 F10 | P2，单独可行性与隐私/性能验证 |
| 验收与顺序 | §10–12 | M0 gate 优先，P1 可延后，P2 不阻塞 MVP |

## M0 验收编号（为任务追踪新增，未改变 scope）
| ID | Given / When / Then 摘要 | 证据类型 |
| --- | --- | --- |
| AC-M0-01 | 在真实 iOS 27 SDK 下创建最小 app、Intent、viewer，构建及有意义的单元测试通过 | Xcode |
| AC-M0-02 | Intent 收到图片+文本，先持久保存原始字节、原文、metadata，再发成功响应 | 单元+真机 |
| AC-M0-03 | 相同 capture UUID 重试，只产生一个正确配对的 issue | 单元 |
| AC-M0-04 | 空文、取消/拒绝听写时不丢已获得的截图；系统取消会中断的情况有可用 fallback | 单元+真机 |
| AC-M0-05 | 无效类型、部分写入、低空间/中断不暴露假成功；重启可恢复完整已提交捕获 | 单元+真机 |
| AC-M0-06 | 测试 App 在前台，截图先于听写 UI，真实 screenshot+note 可在 BugNote 查看 | 真机 |
| AC-M0-07 | 连续 10 次捕获，截图和原文配对正确，零缺失/重复；记录实际返回测试 App 的行为 | 真机 |
| AC-M0-08 | 捕获路径不运行 AI/OCR/PDF/持续录制；不可用或离线时有诚实降级 | 审查+真机 |

编号出现在测试名称和 QA 对照表中，不能仅凭文本出现次数声称已覆盖/通过。
M1–M4 开发时再从 scope 为各切片细化 AC；完整 P0 验收仍以 scope §10 为准。

## UX0（用户另行授权的设计审批）

公开名称为 QAClipbook；原始 SCOPE 不改写。P0 正式流程与 AC-UX 追踪见 [UX](UX.md)、[审批入口](ux/approval.md) 和 [测试计划](qa/UX-test-plan.md)。UI v2 认可仅冻结视觉基线，不能证明正式导航、iPhone 系统行为、真人可用性或业务实现已通过。

## UX1：用户明确覆盖的简化范围

后续两轮答复优先于原 Scope 的多会话前台管理：仅一个当前测试，历史用于已结束记录；首页可直接结束；结束并存历史只清首页，不永久删除；导出失败／取消仍保持当前。移除Projects/Sessions并列导航和目标切换的主要体验；保留原件安全及历史编辑/导出。新AC以 [当前UX](UX.md) 的 AC-UX1 为准，旧AC-UX只作UX0历史记录。具体授权见 [反馈记录](ux/revision-02.md)。

## UX2 / SnapNarrate 用户新基线（2026-10-22）

用户明确选择 V1 Project First（参考图 DesignPreview/Reference/SnapNarrate-ProjectFirst.png），更名 SnapNarrate，仅英文产品。唯一当前项目＋历史列表，4 tabs Projects/Captures/Reports/Settings；中央＋为独立捕获动作，气泡选择 Screen recording / Screenshot + voice note；Captures/Reports 默认全部项目并筛选。无额外会话层。原 scope 原文保留，新用户指令覆盖前台组织及双语产品要求。

具体 AC-SN-01…08、录制停止与项目结束的区别、两步可跳过引导与点击/耗时证据见 docs/UX.md、docs/ux/revision-03.md。真正录屏进入单独系统能力/真机验证；本轮不实现录制服务，不以原型证明成功。
