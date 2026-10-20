# BugNote 进度

更新时间：2026-10-21（Australia/Melbourne）。

- T0 团队迁移：配置与工作流已落地，验证结果见下方。
- M0 App 实现：NOT STARTED；没有 Swift 源码或 Xcode 工程。
- M0 真机 gate：NOT RUN；模板见 docs/qa/M0-device-checklist.md。
- M1–M5：NOT STARTED。
- 下一步：新 Codex 会话选择本仓库，读取 AGENTS.md，按用户授权开始 M0。

## 运行环境与验证
当前云主机为 Linux；Python 3.11+、Codex CLI 0.163.0 可用。没有 Xcode/iOS SDK/模拟器或物理 iPhone。
验证结果：
- `python3 scripts/validate-team.py`：PASS，7 个角色、6 个 skills、scope 原文 SHA-256 和路径检查。
- `python3 -m unittest discover -s scripts/tests -v`：12 tests PASS；测试的是验证脚本，包括零测试、跳过、失败退出码及旧证据隔离。
- `bash -n scripts/verify.sh`：PASS。
- 官方 Codex 0.163.0 JSON Schema：主配置和 7 个角色 TOML 均 PASS。
- Codex CLI 配置读取/skills 动态加载：NOT VERIFIED。尝试 app-server 时，宿主只读用户配置/状态目录和项目信任限制阻止启动；没有修改全局配置或放宽权限。新客户端按 SETUP.md 正常信任并打开仓库后确认加载。
- `bash scripts/verify.sh --doctor`：预期返回 78；缺少 macOS、xcodebuild、xcrun、Xcode 工程。不是 App 编译失败，也不是 App 测试通过。
所有 iOS 构建、Swift 测试、Shortcuts 真机、性能和 TestFlight：**NOT RUN**。

## 交付边界
用户要求先放到现有 GitHub 仓库，以便其他 Codex 对话继续。推送状态以聊天中的实际远端核验结果为准。
配置不会自动安装到任意其他对话；必须选中该仓库/分支或在本机打开 checkout。
不用现在安装本机团队软件；运行 iOS App 时需要 Mac/Xcode。
