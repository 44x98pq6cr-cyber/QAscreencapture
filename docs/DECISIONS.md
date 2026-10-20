# 决策记录

日期：2026-10-21（用户时区 Australia/Melbourne）。

| 决定 | 来源 / 理由 |
| --- | --- |
| 使用原生 Swift 和 Xcode，团队迁移到 Codex | 用户本次明确请求 |
| iOS 27+、Swift 6、SwiftUI、SwiftData+文件、App Group inbox | 用户上传 scope，保持目标；SDK API 仍需实际验证 |
| 本轮交付团队，不执行附件 §12 的 App 实现指令 | 区分当前请求与附件中的指令 |
| 保留 7 角色、按需派工，模型继承当前 Codex | 避免 Claude 模型名/套餐假设、不可用模型与自动额度消耗 |
| 去除自动阶段审批和 Claude hooks；使用显式证据 gate | 不把旧权限模型伪装成 Codex 的强制控制 |
| 不引入 Android、CloudKit 同步、LiDAR、抠图 | 原模板通用建议与 BugNote scope 不符 |
| 文档统一为 docs/ | 避免 macOS 默认文件系统的 Docs/docs 冲突，scope §8.2 允许实际布局调整 |
| 云端 Linux 只验证团队工具；Mac/真机负责 iOS 结果 | 无法从 Linux 静态检查推断 SwiftUI/Intent/性能成功 |
| 不部署 MCP、不安装外部技能/插件或签名材料 | 当前团队配置无需这些依赖；Mac 按实际工具能力启用 |
| 提交并推送到现有 QAscreencapture 仓库供新对话使用 | 用户后续要求先放到 GitHub；不额外创建重复仓库 |
