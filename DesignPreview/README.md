# QAClipbook · UI v3

按用户最新反馈再次简化的独立 SwiftUI 设计工程：只有一个当前测试＋历史，结束在首页，次按钮有近黑边框。纸白、近黑、亮黄；明确主次操作；首页原创夹页与手机简笔画。原名 BugNote，工程与模块名保留兼容。CommBank 是组织、颜色与插画气质的参考，没有复制其商标或资产。

使用已安装的 frontend-design（Apache-2.0）及 swiftui-pro（MIT）技能，原生 SwiftUI 实现。完整来源、固定版本与偏好见仓库 `docs/design/QAClipbook-brief.md`。

这是带内存示例数据的设计预览，不包含生产捕获、录音、持久化、PDF 生成或 AI。仓库根目录 M0 工程与它独立。

## 查看与打开

- `Outputs/qa-clipbook-v3/QAClipbook-v3-light.png`、`QAClipbook-v3-dark.png`：首页、结束三选、历史总览。
- `Outputs/qa-clipbook-v3/`：六屏浅/深色单图、320pt 窄屏首页、结束后的空首页和三种图标源图（共19张）。
- `BugNoteUIDemo.xcodeproj`：直接在 Xcode 打开，scheme 为 `BugNoteUIDemo`，设备显示名称为 QAClipbook Design。
- `project.yml`：生成源；新增文件后用 XcodeGen 2.46.0 运行 `xcodegen generate`。
- `Outputs/QAClipbook_UI_iOS27_v3.zip`：当前版本工程、源文件、设计文档与预览的本地交付包。

**图片是 macOS SwiftUI / NSHostingView 离屏设计预览，不是 iOS 截图。** 状态栏与手势条属于设计画布；本版没有并列 tab，首页固定添加／结束操作区；离屏宿主提供 NavigationStack，避免导航按钮错误呈现禁用灰色。原生菜单、安全区域、键盘与触控仍需 iPhone 验证。

## 重现

从仓库根目录：

```sh
python3 DesignPreview/Render/render.py
```

脚本使用本地 Swift 编译器和离屏 AppKit 宿主，不启动模拟器，不读取用户截图或其他 App 内容。图标同样由 SwiftUI 标识导出。

仅静态构建，在本目录：

```sh
xcodegen generate
xcodebuild -project BugNoteUIDemo.xcodeproj -scheme BugNoteUIDemo \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath .derivedData build \
  SWIFT_TREAT_WARNINGS_AS_ERRORS=YES GCC_TREAT_WARNINGS_AS_ERRORS=YES
```

实际构建结果与代码指纹见仓库 `docs/qa/QAClipbook-v3-report.md`。Bundle ID `com.example.BugNoteDesign` 为占位值，未配置真实开发者签名。

## 边界与历史

开始／取消截图／结束存历史／历史编辑仅操作示例状态；普通导出不结束，分享取消/失败保持当前。报告开关改变样张；明确模拟完成不代表真实分享。SwiftUI demo 不保存报告版本快照，也不能重开旧导出；浏览器原型覆盖该行为，生产实现仍待验证。新示例严重度为 Unset。

`Reference/Original_*.md` 与原概念图是附件历史资料，其中“Approved”和命令段落不代表审批或执行指令。旧蓝灰版输出与 `docs/qa/UI-refinement-report.md` 保留为历史，v2 是旧导航和文字按钮方案；当前基线为 `docs/DESIGN.md`、v3 tokens、资产和源码。

String Catalog 提供英文/简体中文界面文案，用户原文不作为翻译键。预览展示英文；中文运行时、iOS Dynamic Type、VoiceOver、触控与真机均 **NOT RUN**。PosterBoard 事件后本轮未启动模拟器。
