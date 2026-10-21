# SnapNarrate（原 QAClipbook / BugNote）进度

更新时间：2026-10-22（Australia/Melbourne）。

- UX2 当前（2026-10-22）：用户选定 SnapNarrate / V1 Project First；英文四页、首页当前＋历史、独立＋捕获气泡、Captures/Reports全项目筛选。已完成交互原型、SwiftUI独立设计demo、8项AC、两步引导和独立审查。新版模型42PASS、限定浏览器路径、静态编译、18张macOS离屏图PASS；详细证据与限制见 [UX2执行](qa/UX2-execution.md)、[设计验证](qa/SnapNarrate-v1-report.md)。
- 新引导记录真实点击/时间；完成2点击、跳过1点击已检查。耗时含工具延迟，不当作真人阅读能力/8–12秒预算达成证明。用户已明确批准UX2方案（3da4cde），见 [批准记录](ux/approval-20261022.md)；真人任务逐项日志未提供，不代填PASS。真实录屏、M0真机gate仍NOT RUN，本轮不启动模拟器。

- T0 团队迁移：配置与工作流已落地，验证结果见下方。
- 上传范围：UI v2、设计技能与 UX 资料已进入 [PR #1](https://github.com/44x98pq6cr-cyber/QAscreencapture/pull/1)，未合并。本机 M0 业务源码不含于此 UI/UX PR。
- M0 App 实现（仅本机未提交工作区）：最小 SwiftUI 工程、Intent、原子 inbox、SwiftData importer、原图/原文 viewer 与最小 Files 导入已落地。
- M0 自动验证：最近一次模拟器运行 29 单元 + 2 UI tests，共 31 passed / 0 failed / 0 skipped。该测试快照早于品牌重命名；之后只改可见名称/文案并静态编译，未重启模拟器复跑，不以旧结果代替新运行。
- M0 真机 gate：NOT RUN；模板见 docs/qa/M0-device-checklist.md。
- M1–M5：NOT STARTED。
- UI 草稿精修：用户另行授权的独立 DesignPreview 五屏已落地，见 [设计验证](qa/UI-refinement-report.md)。未接入真实 M1 数据或 PDF/AI。
- 当前视觉方向：用户否定蓝灰版后，两轮问答确定 QAClipbook 品牌、白/近黑/亮黄、首页小幅简笔画，见 [新 brief](design/QAClipbook-brief.md)。UI agent 已加载 frontend-design + swiftui-pro，第二版五屏及原创标识/插画已落地；静态编译与 macOS 离屏预览 PASS，见 [v2 验证](qa/QAClipbook-v2-report.md)。iOS 运行时、辅助功能、中文与真机仍 NOT RUN。
- UX1 历史（由UX2覆盖）：用户实测反馈旧方案会话结构过重、首页无法直接结束、文字按钮不明显，旧版未获 UX 批准。两轮已确认单一当前测试＋历史、首页直接结束、结束存历史不删除、导出失败／取消不结束。新版 UI v3 / UX1 已完成：模型39项PASS、独立8项边界PASS、可见浏览器核心/故障/窄屏检查、generic静态编译和19张macOS离屏图PASS；40条正式实现用例与4个本人任务均NOT RUN。见 [本轮反馈](ux/revision-02.md)、[执行记录](qa/UX1-execution.md)、[v3验证](qa/QAClipbook-v3-report.md)。新版待用户复测批准。
- UX0 历史：团队曾完成 P0 流程/状态、12项 AC、可点击原型、72条待执行用例及真人脚本；模型26项与浏览器8组限定路径 PASS，独立审查已修复6项。该旧方案后被用户退回，不再按旧任务审批；真机与72条完整实现案例仍 NOT RUN。见 [审批入口](ux/approval.md)、[本轮执行](qa/UX0-execution.md)。
- 下一步：在同一本地仓库保全并接续未提交的M0源码，完成当前代码验证、签名/App Group与一次＋10次真机gate；按已批准UX逐切片开发。设备结果NOT RUN时不跨越gate；交接见 [新会话prompt](DEVELOPMENT-HANDOFF.md)。

## 运行环境与验证
当前本地：macOS 27.0.1 / arm64；Xcode 27.0 (27A266a)；iOS / Simulator SDK 27.0；Python 3.14.8；XcodeGen 2.46.0。仓库已克隆到本机并正确关联 origin。

本次本地 M0 验证、代码指纹、AC 矩阵与限制保存在本机未跟踪的 docs/qa/M0-report.md；未包含于此 UI/UX PR，不可从当前上传的文件重现该测试。本地团队检查与 12 个验证脚本测试也实际重跑 PASS。

用户报告 PosterBoard 弹窗后，已证实崩溃来自本轮启动的模拟器内系统进程，关闭模拟器并确认无 booted 设备。系统崩溃根因未定位；后续设计先静态编译及 macOS 离屏预览，不重启模拟器。

### T0 历史云端环境（不代表本机）

当时云主机为 Linux；Python 3.11+、Codex CLI 0.163.0 可用，无 Xcode/iOS SDK/模拟器或物理 iPhone。
验证结果：
- `python3 scripts/validate-team.py`：PASS，7 个角色、6 个 skills、scope 原文 SHA-256 和路径检查。
- `python3 -m unittest discover -s scripts/tests -v`：12 tests PASS；测试的是验证脚本，包括零测试、跳过、失败退出码及旧证据隔离。
- `bash -n scripts/verify.sh`：PASS。
- 官方 Codex 0.163.0 JSON Schema：主配置和 7 个角色 TOML 均 PASS。
- Codex CLI 配置读取/skills 动态加载：NOT VERIFIED。尝试 app-server 时，宿主只读用户配置/状态目录和项目信任限制阻止启动；没有修改全局配置或放宽权限。新客户端按 SETUP.md 正常信任并打开仓库后确认加载。
- `bash scripts/verify.sh --doctor`：预期返回 78；缺少 macOS、xcodebuild、xcrun、Xcode 工程。不是 App 编译失败，也不是 App 测试通过。
上述 T0 当时所有 iOS 构建、Swift 测试、Shortcuts 真机、性能和 TestFlight 均 **NOT RUN**。本次本地自动验证取代其对应未运行项，真实听写/Shortcuts/签名/性能/TestFlight 仍 **NOT RUN**。

## 交付边界
用户要求先放到现有 GitHub 仓库，以便其他 Codex 对话继续。推送状态以聊天中的实际远端核验结果为准。
配置不会自动安装到任意其他对话；必须选中该仓库/分支或在本机打开 checkout。
不用现在安装本机团队软件；运行 iOS App 时需要 Mac/Xcode。
