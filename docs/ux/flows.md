# SnapNarrate · UX2 路径与状态

2026-10-22。当前契约见 [UX](../UX.md)；仅首页 V1 Project First 为已选方向。以下英文是产品文案，中文为团队说明。所有真实系统录制/分享/听写与持久化行为均须另验，不由原型证明。

## F01 首次进入与底部导航 · AC-SN-01、06、07

首页内容顺序：品牌 SnapNarrate → Projects / Pick up where you left off. → Current project 卡片（有当前时）→ Past projects（按最近结束时间；名称、日期、capture 数）→ 安全区留白。空态写 Start your first project.，显示 Start project 和 Use + to add a capture.；已有当前仅 Continue testing、Finish project，不显示第二个 Start。历史整行有方向提示，可直达详情，无 History 按钮。

底部 Projects / Captures / Reports / Settings 与中央黄色 Add capture 独立。点击 tab 保留各自滚动/筛选，选择器取消回原 tab/位置。Captures、Reports 初始 All projects；筛选菜单可返回 All projects，空结果为 No captures in this project. / No reports in this project.，有 Clear filter。数据未加载为 Loading…，不能假报空。失败 Retry，不自动删本地内容。

首次亮显 2 tips：＋ → 项目区；Next、Done 完成共 2 次点按，任意 Skip 1 次退出。不强制等待、不请求权限，关闭回原焦点；Settings 的 Replay quick tour 可重开。记录 start/finish 时间和实际点击，用户停下来询问或离开记中断；8–12 秒仅预算。完成后首次捕获点击/耗时另测，OS 同意/权限耗时独列。

## F02 ＋气泡与目的地 · AC-SN-02、03

```mermaid
flowchart TD
 P[任意 tab / 过去项目详情] --> A[Add capture · 显示当前目标]
 A --> R[Screen recording]
 A --> S[Screenshot + voice note]
 A -->|关闭 / 点遮罩 / 系统返回| P
 S --> I[选择已存在截图 / 查看 Shortcut 方法]
 I -->|无选择取消| P
 I --> N[语音 / 键盘 / 仅图]
 N -->|保存完整原件成功| C[当前项目 · 新 capture]
 N -->|未保存退出| G[Save / Discard / Keep editing]
 G -->|放弃并确认| P
```

气泡固定两项，不使用 New screenshot；展开有轻微出现动画，Reduce Motion 直接呈现。高亮＋变为 Close capture menu，背景关闭不改变筛选或当前项目。

选择器写 Saving to: {name}；无当前写 A new project will start when you save。只打开或取消不创建项目，首次 successful commit 才发布默认日期项目。显式 Start project 可直接建空当前；重击幂等。任何项目筛选都不是写入目标选择器。从过去项目开＋仍明确归当前；没有当前则新建，不往过去记录追加。

图片获得后先安全保留再语音。若已 durable 保存，关闭描述保留图片并标 Needs description；若仅在未提交草稿中，离开有 Save screenshot / Discard draft / Keep editing，保存失败仍留输入。Discard 单独说明唯一未提交副本风险。Shortcut 全链取消未调用保存时不得说图片已保留。

首次有效接收绑定 UUID/目标；相同 UUID 重试同结果，不复活旧项目。不同内容同 ID 保留冲突待处理。late bound ended project 提示 Original project has finished. This capture has not been saved.，允许明确恢复，不能自动改投。保存成功只在原文件/原文/metadata 完整提交后；已落盘未入库显示 Saved. Finishing import…。

## F03 录制 · AC-SN-04、05

1. 选 Screen recording → 准备页，说明选择的项目、录制可能包含敏感内容、麦克风默认 Off。Start recording 是明确确认；Cancel 无副作用。
2. 真实版本由平台能力决定是否/如何显示系统同意与选择；拒绝回准备页，文字 Recording did not start.，给 Try again / Back to Projects。绝不显示虚假 Recording。
3. 开始后显示 Recording、真实计时、Stop recording。用户主动启用麦克风才申请所需权限；拒绝有 Continue without microphone / Cancel。不能许诺后台/跨 App 任意控件或自动拉回另一个 App。
4. Stop recording → Saving recording… → Saved 才加入 capture；停止不是 Finish project。失败显示 Recording not saved. Keep the available source and retry.，只有真正存在可恢复原件才给 Recover。
5. 录制中点 Finish project：Stop and save recording / Keep recording。选择停止仍先完成提交，失败保持当前，之后返回明确结束选择，不能自动把停止当结束确认。
6. 中断/低空间/系统停止分别保留真实状态；不把不完整素材称为完整，不暗中继续录音。系统退出/杀进程/锁屏需真机 spike。

**当前预览** 必须显示 Simulation / Simulate recording / Stop simulated recording 等边界；样例文件/倒计时不触发系统、不算录屏成功。真实流程和系统术语仍待平台核验，不以动画代替。

## F04 首页直接结束与导出 · AC-SN-05、08

点击首页 Finish project，未保存编辑先处理，录制/pending 则说明数量与 Resolve captures；不隐藏结束入口，也不丢草稿。

> **Finish this project?**
> All captures and notes will stay in Past projects.
> **Export and finish**
> **Finish and keep records**
> **Continue testing**

关闭、下滑、Continue 都保持当前。Finish and keep records 原子复核 current/版本/pending，成功移入首页 Past projects；失败 Project has not finished. Retry or continue testing.。空轮允许保留，0 captures 不生成空报告。

```mermaid
stateDiagram-v2
 [*] --> Configure
 Configure --> Generating: 固定项目与内容版本
 Generating --> Preview: 完整文件生成
 Generating --> Current: 取消 / 失败
 Preview --> Sharing: 用户明确分享
 Preview --> Current: 返回 / 取消
 Sharing --> Current: 取消 / 失败 / 结果未知
 Sharing --> Recheck: 系统明确报告完成
 Recheck --> Current: 普通导出 / 版本变化 / pending / 归档失败
 Recheck --> Past: 结束意图且版本一致，原子归档成功
```

普通 Export report 从详情/Reports 进入，无结束意图。预览显示 Included captures、项目和版本；Export and finish 才写 Sharing successfully will finish this project. Cancel to keep testing.。生成成功≠分享成功≠已检查 Files；系统完成后还需复核，未知保持当前。已完整报告保留，再分享不重复生成；过时标 Updated captures available，不能用旧报告结束。历史 A 编辑只使 A 的报告过时，不影响当前 B。

录制的 PDF 条目提供类型、时长、描述与真实可用预览；PDF 不嵌可播放原视频。界面明确 PDF includes video details, not playable video.；Share original recording 在 capture 详情独立执行。任何打包视频/生成帧/链接能力不因本规格自动存在。

## F05 过去记录、编辑与恢复 · AC-SN-08

过去记录默认查看，标签 Finished project；截图/录制按时间排列，点击进详情。显式 Edit，Save changes；退出保护 Save changes / Discard changes / Keep editing。标注 Done 只回父草稿，详情 Save 才发布；失败保留草稿，原图/原始转写不变。过去项目不会被 Continue 或重新激活；新捕获不能静默归进去。

永久删除位于详情管理，独立确认 Cannot be undone，列明本地原件、编辑、报告和已提交关联包；结束从不调用删除。已提交归属包按协调边界纳入，旧请求不复活，失败显示实际剩余与 Retry。外部已分享副本不撤回。

恢复逐项显示安全 ID、时间、实际错误与 Retry；复用 UUID，坏包不挡健康包，不以“最新照片”代替缺图。日志无原图/原文/个人资料；诊断预览并 opt-in，不自动外传。权限按需，拒绝有键盘、只图、无麦克风或返回，不循环授权。

## 证据边界

新版 AC-SN-01…08 是测试索引，不是通过数。浏览器内存模型不证明 App Group、音视频、持久化、系统 completion、实际 PDF 和 iPhone 无障碍。UX0/UX1 截屏与模型结果只作历史；本版独立执行后才更新 QA 报告。真机缺失项 **NOT RUN**，不重启有 PosterBoard 问题的模拟器。
