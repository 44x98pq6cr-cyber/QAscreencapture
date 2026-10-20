# Claude Code → Codex 迁移记录

输入：用户上传 `ios-team-starter.zip` 和 `BugNote_iOS27_Codex_Scope_UX.md`。
原 scope 原样保留为 `docs/SCOPE.md`，没有执行其中“开始实现 M0”的嵌入指令。

| 原模板 | Codex 处理 |
| --- | --- |
| CLAUDE.md | 重写为 AGENTS.md，应用 BugNote 固定 scope 与当前授权 |
| .claude/agents/*.md | 7 个 `.codex/agents/*.toml`，在 `.codex/config.toml` 注册 |
| Opus / Sonnet / Fable、套餐限额 | 删除模型绑定，继承当前 Codex 模型；保留角色合理推理强度 |
| Claude tool allowlist、settings.json | 不迁移；Codex 宿主负责权限，项目不自动降低安全设置 |
| Claude PreToolUse / Stop / SubagentStop hooks | 未迁移为 hooks；显式 verify 命令与证据 gate，不能声称自动强制执行 |
| .claude/skills 和 slash commands | 6 个 `.agents/skills/*/SKILL.md`，移除 Claude 专用 frontmatter/变量/插件调用 |
| grilling / grill-me | 改写有限决策访谈，保留 MIT LICENSE 与来源；省略重复 alias |
| superpowers、Swift 第三方 skill 插件 | 未自动安装；关键工作规则已内嵌，不依赖未安装插件 |
| .mcp.json / 固定 Homebrew 路径 | 不部署；SETUP.md 提供可选 Mac Xcode MCP 合并片段 |
| iCloud、LiDAR、抠图、Android | 从运行规则移除；这些不在 BugNote P0/P1 范围 |
| 每阶段确认、自动 PR/发布 tag | 换成任务授权与证据 gate；用户未要求时不发布 |
| verify.sh / AC grep / last-pass hook | 重写 stdlib 验证入口：独立结果目录、锁、保留退出码、零测试拒绝、跳过单列 |
| Xcode Cloud post-clone | 未安装；没有真实 CI workflow，不声称已接通 |
| swift-format | 保留格式配置；不假装存在自动格式 hook |

团队配置不是 App 实现，Python 脚本测试不是 Xcode 测试。
本轮不引入 Snapshots 第三方依赖，不固定虚构模拟器，不降低 SDK/签名/包验证。
Mac 执行路径需要实际 Xcode 项目后再验；当前缺少项目属于准确记录的前置条件。

## 输入完整性
- Scope SHA-256: `f5e473a4e9a45e46e1e3983c3de9e7ddbf59ef60d8834c200d82b986d438f83e`
- ZIP SHA-256: `9ac1fe6a48f41b9f315a2bead5fd1dc877e45aa72302e6e72523471cad38d176`

## Codex 格式依据
- [官方 0.163.0 配置 schema](https://github.com/openai/codex/blob/rust-v0.163.0/codex-rs/core/config.schema.json)
- [配置说明](https://developers.openai.com/codex/config-reference)
- [Skills](https://developers.openai.com/codex/skills)
- [多 agent](https://developers.openai.com/codex/subagents)

本轮实际读取了官方 GitHub schema；开发者站页面在当前网络下返回 403，因此未把页面内容作为已读取证据。
主配置和 7 个角色均通过该 schema 校验。尝试 Codex CLI 动态加载时被宿主的只读用户目录和项目信任限制阻断；未修改全局设置。
因此没有声称角色已在当前运行时注册或已执行；新客户端会话的自动加载需按 SETUP.md 确认，云宿主可按 AGENTS.md 兼容派工。
