---
name: release-gate
description: 评估 BugNote 发布准备程度并输出证据报告；不会自动上传、打发布 tag 或提交审核。
---

# 发布质量关卡
只在用户要求发布评估时执行；从消息获取版本号，不能自行发版。
1. 读 scope §7、§10，PLAN、PROGRESS 与实际 QA 报告。选定代码版本和设备矩阵。
2. 串行运行相关 Xcode 全量测试和真机检查。必要时使用新的 DerivedData 做完整构建，保留当前 xcresult、日志和代码标识。
3. QA 核对 10 次端到端、50 次可靠性、双语 50 issue PDF、离线/AI不可用、重启、权限与无障碍。
4. 核对真实性能数据：非捕获时 FPS/卡顿、save P95、捕获峰值内存、能耗/热状态；与 scope 目标比较，未测就是未通过该 gate。
5. 审查隐私用途说明/manifest、签名 entitlement、App Group、支持语言/设备声明、测试分发与实际实现的一致性。
6. spec_critic R3 独立查证据缺口；P1 可选，P2 单独 gate，不给 MVP 偷加 CloudKit/账号/订阅要求。
7. 写 docs/release/<version>.md：逐项 PASS/FAIL/NOT RUN/SKIPPED、证据、阻断及处理方式。
8. 有未完成 P0 或未知 required 结果时不能叫 release-ready。准备好具体可审阅结果后，才处理用户明确要求的上传/发布步骤。
