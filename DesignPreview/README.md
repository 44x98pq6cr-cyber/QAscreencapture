# SnapNarrate · Project First 设计工程

按用户选定参考图和三项答复重做：SnapNarrate 品牌、仅英文产品、Projects 当前项目＋历史、四 tab 与独立中央＋。加号弹出 Screen recording / Screenshot + voice note；Captures/Reports 默认全部项目且可筛选。原图见 [Reference/SnapNarrate-ProjectFirst.png](Reference/SnapNarrate-ProjectFirst.png)。

## 打开

- `BugNoteUIDemo.xcodeproj`，scheme `BugNoteUIDemo`，设备显示名 **SnapNarrate Design**。内部工程名保留兼容；根 M0 工程独立。
- [浅色总览](Outputs/snapnarrate-v1/SnapNarrate-v1-light.png)、[深色总览](Outputs/snapnarrate-v1/SnapNarrate-v1-dark.png)。
- `Outputs/snapnarrate-v1/`：四页、气泡、guide 各浅深，320pt 首页，2总览与3图标，**18张PNG**。
- [完整可点击流程](../docs/ux/snapnarrate.html)、[设计说明](../docs/design/SnapNarrate-design.md)、[UX](../docs/UX.md)、[验证报告](../docs/qa/SnapNarrate-v1-report.md)。

图片是 macOS NSHostingView 离屏设计研究；状态栏/手势条是画布，材质是 macOS 呈现，**不是 iOS 截图或 iOS27 Liquid Glass 运行证明**。只有一个当前项目，历史不重新激活。SwiftUI demo 的捕获/报告/分享为显式模拟，不使用真实摄像头、屏幕、麦克风或用户素材。

从仓库根目录生成当前图：

```sh
python3 DesignPreview/Render/render_snapnarrate.py
```

本目录内静态编译（不启动模拟器）：

```sh
xcodegen generate
xcodebuild -project BugNoteUIDemo.xcodeproj -scheme BugNoteUIDemo \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath .derivedData build \
  SWIFT_TREAT_WARNINGS_AS_ERRORS=YES GCC_TREAT_WARNINGS_AS_ERRORS=YES
```

SwiftUI 新源为 `BugNoteUIDemo/SnapNarrate/`。旧 `BN*` 与旧 `render.py`/v2/v3输出保留为历史，App root 已切换 SNRootView。旧源码/截图不冒充当前结果。项目无新增第三方运行依赖；设计使用 frontend-design / swiftui-pro，固定许可见旧 brief 与仓库技能目录。

## 实现边界

原生 demo 包含四页、全项目筛选、当前/历史查看、捕获选择与样例截图/录制、结束三选、版本报告和模拟分享、Settings 重播两步引导。捕获详情只读；原生编辑、原件分享、真实PDF均未接入。App入口使用本机AppStorage标记首次引导，跳过/完成后不再自动出现，Settings可重播；该首次启动行为仅源码和静态构建核对，运行时NOT RUN。离屏store默认关闭guide，Settings可重播并在内存记点击/秒数；HTML原型另覆盖首次引导、编辑/退出保护和本地计数。两者不共享生产业务存储，不宣称功能完全一致。

所有界面为英文；保留用户输入原文。旧 catalog 中文译文已移除，内部数据/类型/Bundle ID 保留兼容。真机、中文运行、VoiceOver、最大字号、键盘/安全区、实际录制和真实分享均 **NOT RUN**（中文产品不再计划支持）。本轮未启动模拟器。占位 Bundle ID，无真实签名。

`Outputs/SnapNarrate_Design_v1.zip` 是本地源文件/预览交付包，排除构建缓存、签名与个人数据；源清单和校验见报告。GitHub 保存源码和预览，不上传忽略的 ZIP。
