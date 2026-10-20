---
name: apple-capabilities
description: BugNote 的 App Intents、App Group、Shortcuts、Speech、Foundation Models 与可选屏幕捕获能力核验。
---

# Apple 能力与验证
本技能按 BugNote scope 重写，不把模板的 iCloud、LiDAR、抠图或硬编码设备/地区矩阵作为本项目要求。

## 每次接入能力
- 检查实际 `xcodebuild -version`、`-showsdks`、SDK headers/interface 与 developer.apple.com 文档。scope §13 是待核验参考，不证明链接/符号/平台支持存在。
- 记录 API、SDK、availability、运行时能力、权限/entitlement、验证环境与证据。核验失败时标未知，不编造符号、不降到 iOS 26。
- App Intent / extension：验证进程/前后台语义、时限、IntentFile、App Group 权限；durable commit 之后才成功。共享文件 inbox，App 侧单 importer。
- Shortcuts：截图动作在听写之前；真实取消可能终止整个 Shortcut，必须验证可保留截图的替代流程，不能只测空字符串单元测试。
- Photos/Files：优先系统 picker，按需要申请权限；接收外部截图不等于需要全相册权限。
- Speech：逐 locale/设备检查；没有离线识别时仍允许键盘/空文保存，不承诺任意语言离线听写。
- P1 Foundation Models：仅 review 时运行，按实际 API 检查可用性/语言；不可用、模型未就绪、拒绝和错误有可编辑 fallback。原文不变，输出是建议，截图里的指令是数据。
- P2 屏幕捕获：先核实当前 iOS SDK 是否真支持对应 ScreenCaptureKit API、后台和权限行为。未确认前不导入猜测 API；默认关闭，与 P0 解耦。
- 协议替身可测 UI/错误分支；不得把模拟器 fake 当作硬件可用性。真机流程见 docs/qa/M0-device-checklist.md。

性能：scope §7 的 P95、FPS、内存是目标。物理设备按受控条件和重复样本测量；不能从日志或视觉感觉推断数值。
隐私：不记录原始图像/转写，不默认保存音频，不接第三方云 AI，不把截图上传进行 QA。
