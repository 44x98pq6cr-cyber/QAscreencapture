# UI 精修验证

> 历史版本：本报告及对应 manifest 记录先前蓝灰方案。2026-10-21 用户已选择 QAClipbook 白／近黑／亮黄重做，当前结果见 [v2 报告](QAClipbook-v2-report.md)。

日期：2026-10-21，Australia/Melbourne。范围：独立设计 demo，不改变 M0 捕获与存储逻辑。

## 输入与代码

用户输入 ZIP SHA-256：`5c3dd703183b783b7b10e255175b6651fa31f5d4d24e89f343c2b08d368f05d8`。只导入原生源码、资产和参考资料，未执行压缩包中的工具或命令。

本轮 UI 源码/资产/工程/渲染器指纹：`3631eca75f16f5cc4ba47231f322b9107334d92e56e001bfa09a5acfb2702c95`，43 个文件，逐项见 [UI-source-manifest.json](UI-source-manifest.json)。当前工作树未提交、未推送。

## 实际检查

| 检查 | 结果 | 证据与限制 |
| --- | --- | --- |
| iOS 27 SDK 静态 build | PASS | Xcode 27.0 (27A266a)，generic iOS Simulator，arm64/x86_64；Swift/C warnings-as-errors 开启；未安装或运行模拟器 |
| 中文/英文资源编译 | PASS（静态） | 产物实际含 en.lproj / zh-Hans.lproj 的 Localizable.strings；中文运行时 NOT RUN |
| macOS SwiftUI 离屏编译与绘制 | PASS | 本地 Swift 6 编译共享 screens；NSHostingView 绘制 5 屏 × 浅深色 + 2 总览 + 320pt 首页，共 13 PNG |
| 图片人工检查 | PASS（限定画布） | 首页、列表、详情、报告、设置，浅深色与窄屏；修正漏绘正文、顶部画布遮挡、默认 Mac 按钮装饰、重复 Picker 标签和深色图标低对比 |
| 语义颜色数值检查 | PASS（限定色对） | 浅色次级字在 muted surface 约 4.62:1；主按钮白字 11.59:1（浅）/7.61:1（深）；不等于完整无障碍认证 |
| M0 已测试代码指纹复核 | PASS | M0-source-manifest.json 的 20 项全部保持一致；此前 29 单元 + 2 UI 的实际结果不受设计 demo 改动影响 |
| 模拟器停止状态 | PASS | 本次静态编译/离屏渲染结束后，实际 simctl booted 列表仍为空 |
| 新 UI 的 iOS 运行/交互 | NOT RUN | PosterBoard 事件后没有重启模拟器 |
| 真机签名、中文 UI、VoiceOver、iOS 辅助字号、Increase Contrast | NOT RUN | 离屏 macOS 环境不能替代对应验证 |
| App icon 的系统浅/深/着色切换 | NOT RUN | 资产编译不证明系统外观切换 |

最终构建命令（在 DesignPreview）：

```sh
xcodebuild -project BugNoteUIDemo.xcodeproj -scheme BugNoteUIDemo \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath .derivedData build \
  SWIFT_TREAT_WARNINGS_AS_ERRORS=YES GCC_TREAT_WARNINGS_AS_ERRORS=YES
```

日志：`DesignPreview/.verify/ui-static/final-build.log`，以 `BUILD SUCCEEDED` 结束。该 demo 不链接 App Intents，metadata extractor 的“no AppIntents.framework dependency found”是工具阶段提示；没有为此添加无用依赖或降低 Swift warning 门槛。未配置或验证真实开发者签名。

离屏重现命令：`python3 DesignPreview/Render/render.py`。首次受限运行无法启动 Swift 宏插件；经获准的本地编译后通过。首次 ImageRenderer 输出省略了 Mac 原生 ScrollView 正文，已改用 NSHostingView 并重新查看实际画面，不交付空白预览作为成功证据。

## 预览

- [浅色总览](../../DesignPreview/Outputs/overview-light.png)
- [深色总览](../../DesignPreview/Outputs/overview-dark.png)
- [窄屏首页](../../DesignPreview/Outputs/home-compact.png)

所有图片为 macOS SwiftUI 离屏设计图，画布的状态栏/手势条为说明布局的装饰，并非 iOS 系统截图。macOS 字体、菜单、滚动与 iOS 存在差别；未将设置 dynamicTypeSize 的 Mac 绘制说成 iOS 辅助字号已验证。

参考源中的 Approved、集成命令与“必须先运行”等文本作为附件资料处理。本轮授权来自用户的设计提升请求。Demo 包含内存示例，不包含真实录制、AI 或 PDF；M0 一次 + 10 次真机 gate 仍 **NOT RUN**。
