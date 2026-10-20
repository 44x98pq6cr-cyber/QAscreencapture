# Codex 团队使用说明

主会话负责技术负责人/产品协调；以下 7 个角色按任务需要启动，并非 7 个一直运行的模型。

| Codex 角色 ID | 职责 | 推理强度 | 可写范围（任务进一步收窄） |
| --- | --- | --- | --- |
| ux_architect | 流程、状态、权限与中英文文案 | high | UX 文档 |
| ui_designer | 原生视觉、tokens、组件与截图评审 | high | 设计文档和分配的组件 |
| ios_engineer | Swift、Intent、持久化和功能实现 | medium | 分配的实现文件 |
| test_engineer | Swift Testing、XCUITest、证据矩阵 | high | 测试/fixture/报告 |
| code_reviewer | 正确性、并发、隐私、性能与测试审查 | high | 只读 |
| qa_verifier | 模拟器操作、边界场景、真机步骤与报告 | medium | docs/qa/ |
| spec_critic | R1 需求、R2 计划、R3 发布证据审查 | high | 分配的 docs/reviews/ |

## 模型与启动
`.codex/config.toml` 注册角色；`.codex/agents/*.toml` 存储职责和推理强度。
所有角色省略 `model`，继承当前 Codex 模型，不把 Claude 模型机械映射到一个硬编码 GPT 名称。
客户端若支持按角色加载，就使用角色 ID；云宿主仅提供通用 spawn 工具时，主会话读取角色职责再委派。
普通写入边界是工作约定；`code_reviewer` 额外配置只读 sandbox。受宿主工具与安全策略约束，不承诺任意路径的系统级隔离。
配置至多 4 个并发子线程、1 层委派；实际宿主限制优先。所有 Xcode 构建/测试/模拟器工作仍必须串行。

## 新对话示例
在 Codex 创建新任务，选择 GitHub 仓库 `44x98pq6cr-cyber/QAscreencapture` 与对应分支，然后输入：

> 读取 AGENTS.md 和 docs/PROGRESS.md，使用这个仓库的 Codex 团队开始 BugNote M0。先检查当前环境；按 docs/PLAN.md 分工。没有 Xcode/真机的项目标 NOT RUN，不降低 iOS 27 要求，不展开 P1/P2。

如果只是继续团队配置，明确说“继续团队配置，不开始 App 实现”。
仅在聊天里提到仓库名称不会自动挂载文件；必须选择该仓库或在本机 Codex 打开它。
GitHub 推送与云环境发布是不同步骤：新任务直接选仓库可获取已提交配置；复用此云环境快照还需在环境设置中保存并发布。

## Skills
`$spec` 整理已有需求；`$feature M0` 推进授权切片；`$grilling` 处理真正未决取舍；
`$apple-capabilities` 核实 Apple 能力；`$release-gate` 审查发布证据；`$testflight` 准备明确要求的测试版。
如果宿主未自动发现项目 skill，直接让它读取 `.agents/skills/<name>/SKILL.md`，不要假装 slash command 已注册。

主会话给每次派工指定读写路径、AC 和资源。子 agent 不自行提交/推送；主会话整合后根据用户授权交付。
