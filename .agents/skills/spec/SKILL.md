---
name: spec
description: 整理或审查 BugNote 需求与验收标准；使用既定 scope，避免重复产品访谈。
---

# BugNote 需求工作流
1. 读 AGENTS.md、docs/SCOPE.md、docs/PRD.md、docs/DECISIONS.md、docs/PROGRESS.md。
2. 本产品已有详细 scope；只补当前任务的歧义、AC 编号、异常路径和证据类型。不从零询问平台/账号/AI 等已确定事项。
3. 需要独立审查时给 spec_critic 分配 R1，输入文件路径和输出 docs/reviews/ 的范围。
4. 只有真正无法推断且影响范围、隐私、成本的决定才调用 $grilling；查文件/工具能回答的事实自己核实。
5. 更新 PRD 索引与 DECISIONS，不改写原始 SCOPE.md，不用模板填空扩充范围。
6. 输出变更、AC、未知事项与后续里程碑；本技能不自动开始 App 实现。
