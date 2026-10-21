# SnapNarrate 平台核验笔记

2026-10-22，Australia/Melbourne。本轮仅设计/原型；不启动模拟器，不运行屏幕/麦克风录制。

## 当前环境与SDK符号

实际命令 `xcodebuild -version` 返回 Xcode 27.0 (27A266a)；`xcodebuild -showsdks` 列出 iphoneos27.0 / iphonesimulator27.0 / macosx27.0。

本机 iPhoneOS27.0.sdk 的 ScreenCaptureKit Headers 已核验：`SCStream.h:475`、`SCContentSharingPicker.h:73`、`SCRecordingOutput.h:93` 声明 SCStream、SCContentSharingPicker、SCRecordingOutput，三者 iOS 27.0 可用。不能把同一头文件里 macOS-only 的 allowedPickerModes 当成 iOS 可用。ReplayKit RPScreenRecorder start/stop在该SDK标记 iOS27弃用，指向 ScreenCaptureKit。

[Apple iOS捕获示例](https://developer.apple.com/documentation/screencapturekit/capturing-screen-content-on-ios)介绍系统内容共享picker、视频文件与滚动缓冲，要求iOS27设备。[ScreenCaptureKit概览](https://developer.apple.com/documentation/screencapturekit)说明系统picker与后台配置。仅证明官方文档/本机声明存在；实际跨App、权限/取消、受保护内容、后台、文件落盘、麦克风及性能尚 **NOT RUN**。不在本轮设计工程接入这些服务。

## 底部与气泡设计

[Apple tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars?changes=_5)用于页面导航；本版4个tab对应4目的地。中间＋为独立动作，不将其当成第5个tab；气泡用两个明确文字标签，关闭不切页或捕获。浮动/半透明效果是HTML近似设计研究，不能称原生Liquid Glass运行证据；也不是Apple要求所有App都放中央加号。真正原生实现应优先系统TabView/原生菜单/工具栏，核验safearea、动态字号、Reduce Motion/Transparency与VoiceOver。

[Apple onboarding](https://developer.apple.com/design/human-interface-guidelines/onboarding?changes=_7)建议简短、可选和情境式提示，没有规定所有用户能容忍的秒数。两步2点击/8–12秒只是本产品初始预算，尚待用户本人走查。计时不强制自动消失，不预先索取系统权限。
