# 在 Codex + Xcode 中启用团队

## Codex
在仓库根目录打开 Codex App、IDE 扩展或 CLI。先查看 `AGENTS.md`。
支持项目配置的客户端从 `.codex/config.toml` 读取 7 个角色，从 `.agents/skills/` 发现 skills。
项目配置通常只在受信任的项目中加载；按客户端正常的项目信任提示处理，不要改全局安全策略。
配置以 Codex CLI 0.163.0 官方 schema 为校验基线；旧版本不认识字段时更新客户端，不要删掉角色限制来绕过错误。

仓库配置不会修改当前已启动会话的工具集或模型。新开该项目会话后查看 skills 列表（CLI 可用 `/skills`），
确认能找到 `feature` 等技能。可说“列出 BugNote 的 7 个团队角色和职责，不执行开发”检查可见性。
云端宿主不加载自定义角色时，`AGENTS.md` 规定通过可用委派工具传入角色职责；没有委派工具则按角色顺序工作。
这种兼容方式不等于已经验证自定义角色在所有客户端运行。

不指定固定模型：团队继承你当前有权限使用的 Codex 模型。推理强度是各角色的配置偏好。
不要把 Claude 的 `model: opus/sonnet/fable` 或插件 marketplace 复制进来。

## Mac 与 Xcode（首次 M0 开发时）
1. 安装包含 iOS 27 SDK 的完整 Xcode，并打开完成系统组件安装和许可证流程。
2. 在 Xcode → Settings → Locations 选择该 Xcode 的 Command Line Tools。
3. 运行 `xcodebuild -version`、`xcodebuild -showsdks`、`xcrun simctl list devices available`。
   必须实际存在 iOS 27 SDK；若没有，记录阻塞，不降低到 iOS 26。
4. 确保 `python3 --version` 是 3.11+。本仓库脚本只使用标准库，不需要 pip/npm 依赖。
5. M0 创建 `BugNote.xcodeproj`，shared scheme `BugNote`，Swift 6、iPhone、deployment target 27.0。
   推荐 target 名称 `BugNote`、`BugNoteTests`、`BugNoteUITests`。这些现在只是计划值；以 `xcodebuild -list -project BugNote.xcodeproj` 验证。
6. 选择你自己的 Signing Team、真实 Bundle ID 和 App Group；App 与实际承载 Intent 的 target 必须共享相同 App Group entitlement。
   Share Extension 在需要时添加；不要为了模板默认值预先开启 iCloud。
7. 将 `scripts/ios.local.example.toml` 复制为 `scripts/ios.local.toml`，按 `xcodebuild -showdestinations -project BugNote.xcodeproj -scheme BugNote` 填入精确 destination。
   固定模拟器设备与系统版本，不使用 `latest`。真机 ID 也从该命令读取，勿提交机器专属设置。
8. 运行 `bash scripts/verify.sh --doctor`，然后 `--quick`、`--ui` 或 `--all`。修复实际出现的问题。
9. 连接/信任/解锁 iPhone，开启 Developer Mode，在 Xcode 中先签名运行一次，再运行 `--device` 和 `docs/qa/M0-device-checklist.md`。

`--device` 不自动注册设备、更新 provisioning profile 或上传构建。Xcode 单元测试不能证明跨 App 的 Shortcut 行为。
缺少真机时继续可独立完成的代码和测试准备，真机 gate 保持 NOT RUN。

## 可选 Xcode MCP
核心流程不依赖 MCP。Mac 上先确认 `xcrun --find mcpbridge` 成功，并在 Xcode 打开项目。
若当前 Xcode 支持桥接，可按 Codex 官方 MCP 配置说明，把以下段落合并到你自己的 Codex 配置（不要覆盖已有配置）：

```toml
[mcp_servers.xcode]
command = "xcrun"
args = ["mcpbridge"]
```

在 Xcode 内完成其要求的授权，再用 Codex 的 MCP 状态确认连接。当前 Linux 会话没有启用/测试该桥接。
未安装原模板的 `mobilebuildmcp`，也不假定 `/opt/homebrew/bin` 存在；构建用 xcodebuild、设备管理用 xcrun。

## 验证命令的结果
`--doctor` 是前置检查；`--quick/--ui/--all/--device` 才运行测试。
退出码：0 = 所选检查通过；1 = 验证失败；2 = 有跳过/预期失败等待评估；64 = 参数错误；
69 = 构建资源被占用；78 = 缺少平台、SDK、工程、destination 或 Python 条件。xcodebuild 本身失败时保留其退出码（可能与上述数字重叠，以报告 stage 为准）。
每次测试使用独立 `.verify/<run>/`，保存日志和 xcresult；不会用上次通过结果代替当前运行。
团队配置和脚本测试通过不等于 App 已编译或已发布。
