# QAClipbook 视觉重设计 brief

2026-10-21，两轮用户偏好问答。本次选择为设计实施依据，不延用上一版“必须保留蓝灰色”的限制。

- 产品名称：**QAClipbook**。
- 调整范围：整体可重做，包括配色、布局、按钮和标识。
- 视觉气质：清晰利落的现代效率工具。
- 基础配色：白底、近黑文字、亮黄品牌色。
- 用户参考：CommBank 的优秀 UI 和极简简笔画。用户已纠正“优秀 AI”为“优秀 UI”，本轮没有新增 AI 授权。
- 插画：允许首页有一小幅，增加亲和力；需要与截图、笔记、夹页的产品主题相关。
- 待解决问题：灰色面积过大、表面层次混杂、很多按钮权重接近。

## 执行原则

每屏只有一个最突出操作，黄底黑字；次动作采用文字或清晰细描边。普通内容依靠排版和空间组织，减少带填充的按钮形容器。首页优先呈现活动会话、已捕获问题与继续工作的路径，简笔画保持小幅。

参考 [CommBank 官方应用页](https://www.commbank.com.au/digital-banking/commbank-app.html) 与 [设计负责人案例](https://www.jessie-co.com/portfolio-commbank-app) 的层级和插画思路，原创 QAClipbook 标识与图形；不复制银行商标、插画或金融页面内容。

## 设计技能

用户要求由 UI design agent 加载设计技能再实施。项目已安装并由该 agent 实际读取：

- `frontend-design`，来源 anthropics/skills，固定提交 `41bbe19d1a1a7eaab5e7bb9050a417e5c6cffc8f`，Apache-2.0。用于基于 brief 做明确的视觉选择与截图批评。
- `swiftui-pro`，来源 twostraws/SwiftUI-Agent-Skill，固定提交 `ce32af1693b9e78a7d22ff48001c97a304d32063`，MIT。用于原生布局、控件、可访问性与本地化约束。

路径分别为 `.agents/skills/frontend-design/`、`.agents/skills/swiftui-pro/`。保留上游原文与许可证；网页 CSS/hero 建议不机械用于移动工作界面，平台符号与版本仍以本机 SDK 为准。不引入第三方运行依赖。

## 功能与验证边界

先在独立 DesignPreview 中重设计，不增加真实项目/会话、AI、PDF 或录制实现。App 可见品牌同步为 QAClipbook，内部存储标识、现有数据与最低 iOS 版本保持兼容。

PosterBoard 事件后继续使用 iOS 27 静态编译与 macOS SwiftUI 离屏检查，不重启模拟器。图片不称为 iOS 截图；真机、系统 UI 交互与无障碍运行时标 NOT RUN。
