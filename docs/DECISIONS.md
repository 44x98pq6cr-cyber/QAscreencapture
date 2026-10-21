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
| 用户已授权本地 M0，使用现有 checkout 与仓库团队职责适配派工 | 本机主目录已切换到 QAscreencapture；本轮不自动 commit/push/merge，也不展开 M1–M5 |
| 工程使用已安装的 XcodeGen 2.46.0，由 project.yml 生成并保留 .xcodeproj | Swift 6、严格并发、iPhone、iOS 27.0；没有 App 第三方依赖，新增源文件后重新生成 |
| App Intent 位于 App target，supportedModes 为 .background | 已核对本机 iOS 27 SDK；只请求后台执行，不保证系统 UI 或原 App 返回行为 |
| Bundle ID / App Group 使用明确占位值，Team 留空 | 不发明注册或 provisioning；真实签名由开发者配置，模拟器成功不证明真机权限 |
| 文件 ready 原子发布是提交点；成功响应在写入、同步和发布之后 | 原字节与原文先写 staging，完整提交才可导入；fsync 不代表已经证明突然断电可靠性 |
| 重试以已发布的 capture UUID + 原始内容校验，保留首次提交时间 | 不把未发布 staging 说成已经预留 UUID；冲突或部分 stage 保留供诊断，重试须使用同 UUID |
| processed 保留独立原图及 metadata；App-only SwiftData context 单一串行导入 | 文件先到稳定位置再写 DB；新 context 关闭 autosave，失败 rollback；重启补导且 UUID 唯一，不在 Intent 写 DB |
| 坏 ready 隔离、坏 processed 原位保留、DB metadata 冲突不覆盖原记录 | 正常包继续导入，viewer 仍显示待修复状态；M0 不做自动清理或完整修复界面 |
| 图像仅接收 PNG/JPEG/HEIC，每图上限 40 MiB，写入预留 16 MiB 空间 | 捕获读取头部/属性校验并保留压缩原字节，不请求像素解码或重编码；真实内存/低空间行为仍待硬件验证 |
| 文件 Data Protection 为 completeUntilFirstUserAuthentication | 兼顾首次解锁后的后台共享；开机未解锁、锁屏与实际签名能力均需真机验证，不承诺无条件成功 |
| M0 提供最小 Files 图片导入；听写前本地副本是取消恢复方案 | 系统听写取消可能中断整条 Shortcut；不能靠空字符串测试宣称自动保图，Share Extension 延后至 M1 |
| DEBUG UI tests 使用独立临时 inbox 与内存 store | 合成 PNG，无个人截图；不删除真实 App Group 内容，release 不提供测试注入入口 |
| 用户后续要求提升 UI kit，以独立 DesignPreview 工程并行设计 | 用户要求优先于模板“gate 后才做视觉”的默认顺序；不改 M0 存储，不把附件里的 Approved 当作本轮审批 |
| PosterBoard 事件后停止模拟器；设计使用静态 iOS 编译和 macOS 离屏检查 | 离屏图不称为 iOS 截图；设备与无障碍运行时保持 NOT RUN |
| 用户两轮问答确定 QAClipbook 新品牌与白/近黑/亮黄、小幅首页简笔画 | 用户认为蓝灰版层级不清，整体重设计；参考 CommBank UI，AI 为手误，不新增 AI 功能 |
| 安装项目级 frontend-design + swiftui-pro，由 UI agent 显式读取 | 固定上游提交，保留许可证；少量互补技能，不引入网页构建/下载器或运行依赖 |
| 可见品牌同步为 QAClipbook，内部存储/Bundle/App Group/Intent 类型不改名 | 避免重命名导致既有捕获数据或已配置 Intent 失联；静态编译核验，模拟器不复跑 |

## UX0 审批准备（2026-10-21）

用户认可 UI v2 并明确要求上传到现有仓库、由团队先做完整 UX 审批／测试。UI 已上传 PR #1；本轮追加 UX 规格、原型、测试矩阵和独立审查，M0 业务源码继续仅留本机工作区。上表涉及 M0 的记录是本地实现历史，不代表该源码已包含于 UI/UX PR。

历史 UX0 导航曾沿用 Projects｜Sessions｜Settings（现已被下方UX1覆盖）；demo 的四入口不自动升级为正式规格。公开品牌为 QAClipbook。具体路由、删除、编辑、报告语义与12项AC以 docs/UX.md、docs/ux/flows.md 和 decisions.md 为准。用户已选择本人先走核心任务，后续扩展参与者；不得擅设5人招募为本轮开工条件。

G1独立规格审查与G2原型验证的限定证据单独记录；G3需用户真实操作并批准具体版本，G4还需M0一次＋10次真机gate和开发切片授权。本轮不开始M1/M2，不自动合并或发布。

## UX1 简化（2026-10-21）

用户两轮确认：仅一当前测试＋历史；首页直接结束；三选导出并结束／结束并存入历史／继续；“清空”仅清首页，整轮保留；取消或失败不结束。当前导航覆盖旧 Scope 前台组织，原文不删除。次操作用清楚边框，不再用孤立说明式文字。

新版源码、原型、11 AC、40条正式实现用例与4个本人任务均重建；历史UX0不代替新版证据。根M0源码继续不纳入资料PR。实际验证和限制见 docs/qa/UX1-execution.md、docs/qa/QAClipbook-v3-report.md。用户复测批准与M0真机gate仍待完成。

## UX2 / SnapNarrate（2026-10-22）

用户选择截图 V1 Project First 并回答：品牌改 SnapNarrate；中央加号冒泡选择 Screen recording / Screenshot + voice note；Captures/Reports 显示所有项目并可筛选。之前明确仅英文产品。本版当前project就是一次测试，不引入project/session两层管理；仅一当前，其余历史。用户已选主页方向，不表示新四页流程和真机能力已经通过。

录屏是用户明确要求的设计入口；原 P2 的设备/隐私/性能验证不能由 UI 授权推断通过。引导目标2步/2次点击、8–12秒，随时Skip；这是设计预算，不是研究得出的用户耐受阈值。计时只记录原型真实耗时，不伪造真人测试结果或系统授权耗时。
