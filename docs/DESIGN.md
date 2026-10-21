# QAClipbook 设计基线

用户已于 2026-10-21 认可 UI v2 视觉基线并授权上传；正式 UX 与真机能力尚待审查/审批，见 [审批备注](design/QAClipbook-approval.md)。

2026-10-21，Australia/Melbourne。用户明确将公开名称改为 **QAClipbook**，允许整套视觉重做，选择清晰利落的现代工具、白底／近黑／亮黄，以及首页的一小幅原创简笔插画。CommBank 是颜色克制、清晰组织和亲和插画的参考，不复制其商标、界面或插画。用户此前的“AI”是“UI”手误，本轮没有新增 AI 功能。

本轮只重做独立 `DesignPreview/`；M0 存储、捕获、数据库、App Group 与真机 gate 不属于视觉实现。界面操作仅改变内存示例。正式产品导航与里程碑仍以 PRD / PLAN 为准。

## 设计决策

六个核心浅色值：

| 角色 | 值 | 用途 |
| --- | --- | --- |
| 页面纸白 | `#FFFFFF` | 页面与普通内容保持同一底面，避免灰上叠灰 |
| 墨色 | `#171713` | 标题、正文、次操作、选中导航 |
| 亮黄 | `#FFD928` | 每屏唯一主操作的实色背景、原创标识与少量插画 |
| 淡黄 | `#FFF6CC` | 预留有语义的轻强调，不能作为普通卡片默认底色 |
| 次文字 | `#62625A` | 有用但次要的上下文，不降低正文可读性 |
| 分隔线 | `#E5E5DD` | 仅用于真实分组、报告纸边界 |

严重度另有语义红／绿及图标；不能只凭颜色判断状态。`BNAccent` 的深金色是可读辅助色，而不是黄色文字；正文链接、次按钮与开关均使用墨色。所有色值的原生资源、macOS 离屏调色板与 `DesignPreview/Design/tokens.json` 同步。深色采用中性黑、暖白与同一亮黄，不回到灰蓝。

字体使用 SF 系统语义字阶；英文和中文均通过 String Catalog，保留 Dynamic Type。一级页标题使用 largeTitle，活动对象使用 title2，正文与动作使用 body / headline，元信息使用 subheadline / footnote；不靠装饰性全大写、超宽字距、统计大数字塑造“高级感”。

每屏只有一个清楚的主操作：黄底墨字。次操作用墨色文字；筛选用实黑选中态和透明底墨字未选中态。普通内容和状态不是按钮，不能赋予同样的灰色圆角填充。主按钮至少 54pt，其他交互至少 44pt；内容靠间距、对齐与字阶分组。无渐变、阴影或常驻动画。

## 页面结构

- **Sessions**：紧凑品牌行；Sessions 标题、工作提示和 124×110pt 小插画；活动会话、版本和捕获数量；黄色“Review captured issues”；文字“Pause / Resume sample session”和“New session”；最近捕获的问题行。移除营销口号、三列大统计和重卡框。
- **Captures**：会话上下文、明确的严重度筛选、内容行和唯一黄色“Add example issue”。编号只是问题识别信息，不作为装饰。
- **详情**：返回与黄色 Save；问题标题和严重度；Details / Original note / Environment；可读的截图与观察记录。原文与修改的观察分离。Save 只修改示例内存。
- **报告**：会话与问题数量；前置的黄色“Preview export action”及明确的未导出说明；纸页显示品牌、问题、截图和原文。开关只改变纸页样式，不生成 PDF。
- **设置**：品牌、按需捕获、示例数据、无需账号和本地隐私说明。移除 AI、持续录制的展示区，不制作假开关。

iOS 使用系统 TabView；macOS 离屏研究保留简化 tab 画布。两者不是像素相同的原生运行证据。首页“查看捕获”切换 Captures tab；详情可返回。

## 原创视觉

`BNBrandMark(width:)` 是黄底墨线夹页标识，使用 SwiftUI 几何与 SF checkmark，不引用上传的甲虫位图。`BNClipbookSketch()` 用截图手机与带勾笔记页表现“截取＋记录”，没有 CommBank 菱形或银行元素。均无新图片依赖。

`BNSampleScreenshot(showAnnotation:)` 是 SwiftUI 绘制的结账页：托特包、商品名、配送、价格和支付按钮，加黄色无响应标注。替代灰色骨架条；外部明确写 Illustrative sample，不冒充用户截图。金额仅用于此示意内容。

主会话已用此原生标识离屏导出并替换 Light / Dark / Tinted 三种 1024px AppIcon，替换原甲虫图标。项目内部 BN / BugNote 类型名不等于公开品牌，避免无关改名影响现有编译入口。

## 实际采用的技能与自评

实际读入仓库已审核安装的 `.agents/skills/frontend-design/SKILL.md`（上游 `anthropics/skills`，固定 `41bbe19d1a1a7eaab5e7bb9050a417e5c6cffc8f`），应用“依据用途与用户偏好形成字阶、颜色和布局，再看图批评”的方法，没有照搬网页 hero 或 CSS。

实际读入 `.agents/skills/swiftui-pro/SKILL.md`（上游固定 `ce32af1693b9e78a7d22ff48001c97a304d32063`），仅加载 design、accessibility、resizability、localization、views。使用语义字体、44pt 交互、文本与图标标签、ViewThatFits、String Catalog 和系统 tabs。技能内的 Xcode 27.1 / Swift 6.4 / 设备声明不是机器事实；本轮没有升级或修改 iOS 27.0 部署要求，也没有采用要求 27.1 的 API。

实现后的源码自评：去掉泛化口号、装饰性 eyebrow 与表面层叠；黄色保留给主操作和品牌；用具体问题与结账内容提供信息密度。没有把“现代”简化成整页玻璃或装饰动画。后续必须在最终截图中检查字阶、首屏任务可见性、中文换行与深色的截图边界，不能凭源码代替视觉评审。

参考：[CommBank 官方 App](https://www.commbank.com.au/digital-banking/commbank-app.html)、[设计负责人案例](https://www.jessie-co.com/portfolio-commbank-app)、[Linear 2026 权重与层级改版](https://linear.app/now/behind-the-latest-design-refresh)、[Apple 系统设计讲解](https://developer.apple.com/videos/play/wwdc2025/356/)。参考提供方向，最终组件为原创 SwiftUI。

## 验证边界

本设计子任务未取得构建资源；主会话负责静态编译、NSHosting 离屏预览、图标导出和最终打包，实际命令与结果见 [QAClipbook v2 验证报告](qa/QAClipbook-v2-report.md)。

设计 agent 已查看主会话生成的浅色／深色总览、详情、问题列表、设置及 320pt 首页图，修复标注遮挡金额、设置行右对齐、筛选描边毛刺。最终源码取消筛选外描边；此修复的最终截图与编译结果以 QA 报告为准。

本轮模拟器／真机、VoiceOver、辅助字号、中文运行时、Increase Contrast、系统深色交互均 **NOT RUN**。PosterBoard 事件后不启动模拟器。M0 真机 gate 不因这次视觉工作改变。
