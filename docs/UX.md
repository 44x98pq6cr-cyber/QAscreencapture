# SnapNarrate · UX2 行为规格

日期：2026-10-22（Australia/Melbourne）。**用户已明确批准 UX2 / V1 Project First 方案（3da4cde），见 [批准记录](ux/approval-20261022.md)。** 这是设计契约，不是已实现能力声明。当前来源见 [revision-03](ux/revision-03.md)，详细路径见 [flows](ux/flows.md)，审批见 [approval](ux/approval.md)。

本版替代 UX1 的单首页、无 tab、中文界面与 QAClipbook 品牌。保留最多一个当前项目、结束不删除、取消分享不结束、不可变原件与导出版本保护。[SCOPE](SCOPE.md) 原文不修改；用户已授权录屏**设计**，没有因此证明或实现跨 App 录制，也没有自动授权 M1/M2/P2 业务开发。

## 信息架构与项目归属

产品品牌 **SnapNarrate**；所有 App、原型、预览、引导与错误文案为英文。用户自己写的项目名或描述保留原文，不自动翻译。文档与团队沟通可用中文。

| 入口 | 主要内容 | 关键行为 |
| --- | --- | --- |
| Projects（默认首页） | 当前项目卡片；按名称与结束日期显示的 Past projects；最近在前 | Continue testing 进入当前详情；Finish project 直接从首页打开结束选择；过去项目整行可点开，不另设 History 按钮/tab |
| Captures | 全部项目的截图与录制记录，带项目名、类型、时间 | 默认 All projects；Project filter 筛选；筛选仅改变视图，不改变新捕获归属 |
| Reports | 全部项目完整报告版本，带项目名、生成时间和更新状态 | 默认 All projects；项目筛选；打开/分享已有报告，不隐式结束任何项目 |
| Settings | 捕获设置、权限说明、Replay quick tour、本地数据管理 | 不让权限或引导成为浏览/开始的前置 |
| 中央黄色＋（独立动作） | 冒泡选择 Screen recording / Screenshot + voice note | 不是第五个 tab，不改变当前 tab 或筛选；取消关闭后原位置保持 |

首页贴合用户参考：白底、近黑标题、亮黄主按钮、少量灰底、原生图标与明确按钮层级。底部四个标签与中央＋位于安全区内的浮动操作容器；不要宣称苹果要求所有 App 使用此布局。选中 tab 同时使用文字和选中形态，不仅靠黄色小点。内容底部留足 padding，最后一行与 Finish project 不被悬浮栏盖住；大字号时允许滚动，不压缩正文或移除操作。＋无障碍名为 Add capture，关闭时为 Close capture menu；两项气泡有文字、图标和至少 44pt 区域，减少动态效果时直接显示、不弹跳。

**项目模型**：只有一个 current project；过去项目是已结束的记录，不是可恢复的并列活动会话。历史可看、显式编辑、导出，但不接收新捕获或成为当前。首页无需逐次创建项目/填元数据；无当前时 Start project 使用默认日期名称（之后可改）。从＋直接捕获时，首份素材成功保存才原子建立默认当前；仅打开选择器、权限取消或保存失败不造空项目。显式 Start project 创建的空项目可正常结束。

从任意 tab、筛选或过去项目详情打开＋，新捕获只属于**当前项目**；选择器清楚显示 Saving to: {current name} 或 A new project will start when you save。历史页不作为隐含目标。首次有效接收冻结 capture UUID 与目标 ID；重试不得重路由。已经结束的显式旧目标晚到请求进入待处理，不能偷偷写过去项目或改投当前。

## 捕获、录制与安全边界

- **Screen recording** 进入带目的、音频选择、隐私提醒的准备页；用户确认后才请求平台实际需要的系统授权。麦克风默认关闭，开启时按需授权；拒绝不循环弹窗，提供无麦克风或返回。不能点击＋就立即录制。
- 状态为 Preparing → Awaiting system consent → Recording → Saving → Saved；取消授权不新增捕获。明确展示录制状态、计时与 Stop recording；停止只结束录制，**不结束项目**。中断/失败不假报完整保存，有实际可恢复文件才提供恢复；保留源文件直至写入成功。后台、锁屏、跨 App、音频和停止机制必须按实际平台能力说明，不承诺全局悬浮控件、隐形录制或自动返回第三方 App。
- **Screenshot + voice note** 不等于“新建截图文件”。进入方式说明/导入入口：已有截图可由系统 picker 导入；跨 App 的真实截图需要已验证的 Shortcut/Share 流程。截图先于语音；可打字、跳过语音或只保存截图。无图片不显示成功。取消声音不能删除已安全保存的图片；若 Shortcut 取消导致根本未调用保存，诚实说明无法确认并提供重试，不把空文模型测试当保图证据。
- 当前原型中的样例录制、图片、权限、计时、保存与分享都是 **Simulation**，不调用真实系统能力。Screen recording 的真实跨 App 方案、系统同意、停止/恢复、隐私与性能需独立平台 spike 和真机验证，当前 **NOT RUN**。不能把浏览器计时器当成真实录制。
- 图片、录制原文件、原始转写不可变，编辑/标注/人工报告稿分开保存。只有原文件、原文和 metadata durable commit 后才可报 Saved；完整待导入包计入项目，UUID 幂等，冲突保留待处理。低空间、写入失败、未知结果保留输入和重试路径。
- 未保存编辑退出有 Save changes / Discard changes / Keep editing；Save 失败保留草稿。录制中试图结束项目提示 Stop and save recording / Keep recording；停止后仍需保存成功才可继续结束。其他 pending 捕获同样阻止结束，提供 Resolve captures，不自动丢弃。

## 结束、历史与报告

首页当前卡片有明确 **Finish project** 按钮，取消截图回到首页后不需进入详情寻找。打开选择：**Export and finish / Finish and keep records / Continue testing**。关闭或取消等价 Continue testing。存历史不是删除，不使用 Clear/Delete 的含混文案；成功后项目保留在首页 Past projects，失败不清当前。空项目可结束保留，不生成空报告。

归档与接收/保存共享协调边界：已提交但未导入也属于本轮；未提交请求阻止结束；原子复核 current ID、版本和 pending 后才移除当前。晚到旧 UUID 不复活已结束项目。过去 A 的编辑不影响当前 B；删除是独立次级管理，披露原件、派生物、本地报告和关联包范围，确认后执行，失败不假清空；外部分享副本不受撤回。

普通 Export report 只生成/分享，不结束。Export and finish 固定项目 ID、素材顺序/内容/版本和设置；生成与打开分享 sheet 均不结束。取消、失败或结果未知保留当前及完整本地报告。明确系统完成回调后，仍须复核版本、pending 和归档写入；有新捕获/修改则显示 Project changed. Generate an updated report before finishing.，保持当前，可重生成或改选保留记录结束。不能使用旧报告吞掉新内容。快照变化、缺图、低空间和不完整文件不能跳过内容报成功。

**录制与报告**：录屏的完整原文件保留在 Captures；PDF 不能被描述为可播放视频。录制记录在报告中使用明确视频条目、时长与用户描述；有实际可生成的预览图才展示预览。PDF 单文件不包含可播放视频；需要视频时从该 capture 独立分享原文件并明确说明，不伪造链接或自动抽帧能力。这一呈现仍待用户走查及平台 spike。

## 两步快速引导与可访问性

首次首页出现上下文高亮，不再先放欢迎问卷。**目标** 8–12 秒、完成 2 次点击，Skip 为 1 次点击；这是待测设计预算，不是“用户通常愿意等待”的实测结论。第一步高亮＋：Add a capture. Choose a recording or a screenshot with a voice note.，按钮 Next / Skip。第二步高亮当前/过去项目区域：One current project. Keep finished work here.，按钮 Done / Skip。无当前时高亮该区域的空态；不伪造项目。说明图层不触发录制、不发权限请求，不用强制倒计时。

记录实际引导显示时间到关闭/完成的 elapsed、用户点击数、完成/Skip、读屏/大字号条件；中断样本单独标，不混成完成时间。完成/Skip 状态本地记录；Settings → Replay quick tour 可重复。测量原型点击和时间与之后真实权限/OS 页面耗时分开，不能把原型成本当首次捕获总成本。未来实现是否采集分析另需明确；本轮仅测试记录，无外传。

高亮框有清楚对比，文本可滚动且不盖住按钮；焦点进入 tip，VoiceOver 按标题→说明→Next/Done→Skip 顺序，关闭回原控件，Escape/系统关闭视为 Skip。Reduce Motion 禁用弹跳/缩放；Dynamic Type、深色、窄屏、44pt、标签和播报需原生验证。关键按钮清楚可点，禁用给具体原因，不用淡灰文字冒充动作。

## UX2 稳定 AC

| ID | 可观察结果 | 所需证据 |
| --- | --- | --- |
| AC-SN-01 | Projects 当前＋按名称/日期内联过去项目；四 tab＋独立 Add capture；首页直接 Finish；无 History 导航、过去项目不恢复当前 | 新版模型、浏览器/布局、用户任务、原生导航 |
| AC-SN-02 | Captures/Reports 默认 All projects、可筛选且显示所属项目；筛选/历史上下文不更改新增目标；只有一个 current，取消不造空项目 | 筛选/上下文/UUID 模型、用户任务、持久化竞态 |
| AC-SN-03 | ＋显式两种捕获选择；截图先语音，有只图/键盘路径；取消无假成功，原件先提交才 Saved，重试幂等 | 选择器原型、原件校验、M0 真机一次＋10次 |
| AC-SN-04 | 录制先说明/明确同意，麦克风按需；状态与停止清楚，停止不结束项目；取消/拒绝/中断安全且模拟不冒充系统录制 | 原型限定状态、平台 spike、系统/跨 App/音频真机；真实能力 NOT RUN |
| AC-SN-05 | 结束三选；pending/录制阻止结束；保留全部历史；取消/失败/未知分享不结束；版本变化阻止旧快照归档；独立导出不结束 | 失败/并发模型、用户任务、归档/系统分享/PDF 真机 |
| AC-SN-06 | 两步引导可 Skip/replay，无强制计时；记录实际点击/耗时而非虚报 8–12 秒已达成；权限成本另计 | 可见原型、用户实际任务记录、辅助功能原生检查 |
| AC-SN-07 | 全部产品 UI 英文；重要动作可辨、44pt；安全区、长列表、大字、VoiceOver、深色、减少动态不阻核心任务 | 英文检查、浏览器/离屏限定证据、iPhone 可访问性 |
| AC-SN-08 | 编辑/历史隔离、恢复/删除/原件安全、隐私不倒退；独立审查、用户具体版本批准、M0/录屏真机 gate 分开记录 | 新版 QA/审查/用户任务、持久化/重启/隐私设备矩阵 |

所有 AC 当前是契约；运行结果只认本版 QA 执行记录。UX1 的 39 项模型或旧截屏不继承为 UX2 通过。没有设备、系统权限、真实 PDF 或真实捕获的项目标 **NOT RUN**。不为补证据重启发生过 PosterBoard 崩溃的模拟器。
