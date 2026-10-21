# SnapNarrate V1 · 原生设计验证

2026-10-22（Australia/Melbourne）。用户选定 V1 Project First，确认英文、SnapNarrate 品牌、＋选择录屏/截图加语音、全项目筛选。本轮只实现独立设计 demo，根 M0 业务源码未改/上传，不是正式录制产品。

## 原生设计

新 `BugNoteUIDemo/SnapNarrate/` 四个 Swift 源文件承载样例 store、组件、四页和 sheets；App root 切 SNRootView，内部工程/Bundle 名保留。Current project 卡、Continue testing和直接Finish、内联Past projects、四导航和独立黄色＋；Captures/Reports每次点tab恢复All projects。选择器显示当前保存目标；历史不能重新激活；模拟停止不结束项目，结束不删除；普通/结束分享均检查版本。

Settings可重播2步引导并记内存点击/耗时；App入口AppStorage记录完成/跳过，未见时显示一次。该首次启动/重启逻辑只完成源码核对和编译，运行时NOT RUN。原生capture详情只读；编辑、原件分享、真实文件/PDF/权限未接入。HTML另演示编辑、首次引导与失败路径，不能将HTML行为通过挪为原生运行通过。

移除旧catalog的204处非英文译文；新可见品牌/界面为英文，用户原文不翻译。图标改为黄底黑色SF waveform，保留三种Light/Dark/Tinted资产。SwiftUI使用SF语义字阶及caption底栏；大字/VoiceOver/触控仍须设备实测。

## 实际验证

| 项目 | 本轮结果 |
| --- | --- |
| 本机工具 | Xcode27.0(27A266a)、iOS27.0 SDK、XcodeGen2.46.0、Swift6 |
| `xcodegen generate` | PASS，新文件进入target，显示名SnapNarrate Design |
| generic iOS Simulator build、Swift/C warnings-as-errors | PASS，最终含图标与AppStorage入口；[日志摘录](runs/UX2-20261022/ui-build-summary.txt)绑定本地完整log hash。此命令不启动模拟器 |
| `python3 DesignPreview/Render/render_snapnarrate.py` | PASS，macOS离屏编译与18图生成，最终语义字号/筛选修订后重渲 |
| 视觉复核 | 主会话实际查看浅/深总览、320pt首页、气泡和guide；列表可滚动，底部独立导航浮起。当前卡/列表与参考图方向一致 |
| 图标/JSON/catalog | PASS，三图标1024px，tokens/asset JSON/catalog解析；仅静态完整性 |
| iOS/真机运行、首次引导保存/重启、触控/键盘/安全区 | NOT RUN |
| VoiceOver、最大Dynamic Type、Reduce Motion/Transparency运行时 | NOT RUN |
| 真实录屏/听写/系统授权、后台、原件保存、PDF/系统分享 | NOT IMPLEMENTED于设计demo；正式产品NOT RUN |
| 模拟器启动 | NOT RUN；PosterBoard事件后未启动 |

初次编译因sheet(item:)闭包忽略参数失败，修成显式 `_ in` 后重新通过；初始log保留在忽略的 `.verify/snapnarrate-v1/build-initial-sheet-closure-error.log`。最终构建存在无AppIntents依赖的metadata提取提示，未把它当成测试通过或失败。只有设计demo静态通过，不重用更名前M0测试。

18 PNG：四页＋chooser＋guide各浅深12、两总览、320pt首页、三图标。全部 **macOS NSHostingView离屏研究，不是iPhone截图**，画布状态栏/手势条为模拟；macOS材质不能证明iOS27原生Liquid Glass表现。原生demo与HTML样例记录数/材质不同，尚未做一比一运行一致性验收。

源码、资产、工程和图指纹见 [SnapNarrate清单](SnapNarrate-v1-source-manifest.json)。本地 `DesignPreview/Outputs/SnapNarrate_Design_v1.zip` 排除缓存/签名/个人数据；CRC与清单每文件hash校验记录于UX2执行。参考原图仅作用户设计输入，不是Apple规范或系统行为证据。
