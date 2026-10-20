---
name: testflight
description: 准备用户明确要求的 BugNote TestFlight 构建与操作清单；检查实际签名和渠道，不假定 Xcode Cloud 已配置。
---

# TestFlight
本技能的调用只授权用户当前明确要求的范围；准备、上传、外部测试、App Store 发布是不同动作。
1. 读取 PROGRESS、release-gate 结果，核对具体版本、build number、代码状态和尚未通过的 P0 项。
2. 检查当前 Mac/Xcode、实际工程和开发者团队配置；凭证只检查存在/状态，不打印、不提交，不在聊天索要秘密。
3. 完成相关模拟器、真机与性能验证；缺失设备或签名时继续准备可审阅的构建说明并标明阻塞。
4. 根据实际配置选择 Xcode Organizer 或已经存在的 Xcode Cloud workflow；不假定 tag 前缀能触发构建，不新建/推送触发发布的 tag。
5. 准备 app/extension 的 bundle ID、App Group 一致性、隐私说明、测试说明、版本和已知限制清单。
6. BugNote 当前没有 CloudKit 同步；不初始化或部署 CloudKit schema，不引导用户开无关 capability。
7. 若只要求准备，到此交付；若明确要求上传，先落实构建及验证再按可用工具/权限执行授权动作。无法上传时给出针对实际 archive 的 Organizer 分发步骤。
8. 只有在 App Store Connect 实际确认上传/处理/可安装状态后，才报告相应阶段成功。没有 archive 或凭证不能声称已经上传。
