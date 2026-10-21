# QAClipbook UI v3 验证

2026-10-21（Australia/Melbourne）。本轮是用户最新单一当前测试＋历史与明确按钮反馈的设计修订，不是正式 M1/M2 业务交付。[用户决定](../ux/revision-02.md)、[设计](../DESIGN.md)、[独立审查](../reviews/UX1-review.md)。

## 改变与视觉复核

移除并列多会话/tab；首页直接展示唯一当前和问题。添加截图与结束固定在底部安全区，取消回首页可直接收尾。结束三选：Export and finish / Finish and save to History / Keep testing；清首页而保留历史。History/Settings/Export report 有近黑边框，主按钮亮黄。历史审阅/编辑隔离、普通导出不结束、取消/失败不结束、快照版本检查均为内存演示。

主会话实际查看浅/深总览、320pt 首页及结束后空态，独立 reviewer 另看对应图。发现渲染器直接加载 NavigationLink 没有 NavigationStack，导致导航按钮错误显示为禁用灰色；只修渲染上下文并隐藏系统工具栏，重渲后黑边/墨字恢复，产品已有自己的 NavigationStack。

`DesignPreview/Outputs/qa-clipbook-v3/` 共 **19 PNG**：6 屏各浅/深、2 总览、窄屏首页、结束后空首页、3 图标。全部是 **macOS NSHostingView 离屏设计研究，不是 iOS 设备截图**；状态栏/手势条是画布。320pt 图显示底部操作仍在、第三问题需滚动；不据此断言 iPhone 大字/安全区已通过。

## 实际执行

环境：macOS 27.0.1 arm64；Xcode 27.0 (27A266a)，iOS 27.0 SDK；XcodeGen 2.46.0；Swift 6。

| 检查 | 实际结果与证据 |
| --- | --- |
| `xcodegen generate`（DesignPreview 内） | PASS，新增文件进入工程 |
| `xcodebuild -project BugNoteUIDemo.xcodeproj -scheme BugNoteUIDemo -destination 'generic/platform=iOS Simulator' -derivedDataPath .derivedData build SWIFT_TREAT_WARNINGS_AS_ERRORS=YES GCC_TREAT_WARNINGS_AS_ERRORS=YES` | PASS，日志 `.verify/ui-v3/build.log`，结尾 BUILD SUCCEEDED；generic 编译不启动模拟器。预期无 AppIntents 依赖的 metadata 提示不是测试结果 |
| `python3 DesignPreview/Render/render.py` | PASS，macOS 编译及19图生成；最终渲染用正确 NavigationStack。沙箱内 Swift macro 插件无法运行，使用获准本机编译环境重跑，不关闭校验 |
| JSON/token/catalog 解析 | PASS；仅语法完整性 |
| 团队配置与验证脚本 | PASS，7角色/6核心skills；验证脚本12 tests PASS，详见 UX1 执行记录 |
| iOS 实际交互、中文运行时、Dynamic Type/VoiceOver、触控/键盘 | NOT RUN |
| 真机安装、签名、跨 App 截图/听写/后台行为 | NOT RUN |
| 模拟器运行 | NOT RUN；PosterBoard 事件后本轮没有启动 |
| 真 PDF、持久化、系统分享 | NOT IMPLEMENTED 于设计 demo；NOT RUN 于正式产品 |

初次静态编译发现 stored property initializer 中 `Self.sampleIssues()` 无法用于该上下文，改显式类型后最终编译通过；初始日志保留于忽略的 `.verify/ui-v3/build-initial-self-error.log`。没有用旧版构建冒充新版。

SwiftUI demo 不保存报告版本快照或重开旧导出，报告为动态布局样张；浏览器原型覆盖报告版本状态，仍不证明真实 PDF。设计 source/token/asset 指纹见 [v3清单](QAClipbook-v3-source-manifest.json)。旧 v2 清单/输出只对应其历史 Git 版本。根目录本地 M0 业务源码不纳入本轮 UI/UX PR；M0 真机 gate 仍 NOT RUN。

本地包 `DesignPreview/Outputs/QAClipbook_UI_iOS27_v3.zip` 含当前源文件、工程、19图及设计/UX资料，排除缓存、签名和个人数据；CRC 和包内源清单校验结果记 UX1 执行记录。UI v3 仍待用户审阅，不能将两轮偏好问答记为批准。
