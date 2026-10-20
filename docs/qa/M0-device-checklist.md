# M0 真机验证表 — NOT RUN

执行前：记录日期、操作者、设备型号、iOS build、Xcode build、代码 commit（或工作目录内容指纹）、App build、签名方式、语言/网络状态。
测试素材使用无敏感信息的页面和 10 条不同的中英文测试句。证据不得包含个人内容。

| 步骤 | 预期 / 观察重点 | 当前结果 | 证据 |
| --- | --- | --- | --- |
| Xcode 安装运行最小 BugNote，设置 App Group | Intent 与 App 能访问同一 inbox | NOT RUN | — |
| 创建活动会话或选择 Quick Capture | 捕获目的地可核对 | NOT RUN | — |
| 配置 Take Screenshot → Dictate Text → Save BugNote Issue | 图片变量和原文变量正确；记录实际语言下的动作名称 | NOT RUN | — |
| 在无关测试 App 中触发一次 | 截图不含后出现的听写 UI；原图原文配对 | NOT RUN | — |
| 记录听写结束、成功提示、返回测试 App 行为 | P95 数据需另测；不凭感觉声称性能达标 | NOT RUN | — |
| 连续 10 次，分别说不同原文 | 10 条、零丢失/重复/错配；截图逐张核对 | NOT RUN | — |
| 取消/拒绝听写、空原文 | 记录 Shortcut 是否中止，截图保留及 fallback 是否可用 | NOT RUN | — |
| 终止 BugNote 后捕获，再重新打开 | 已确认保存的捕获可恢复，重复导入不重复创建 | NOT RUN | — |
| 网络断开，AI 不可用 | 截图/手动输入/保存可用；真实听写 locale 限制如实记录 | NOT RUN | — |
| Back Tap 和支持机型的 Action Button | 分开记录支持/不适用/未测，不能以一个代替另一个 | NOT RUN | — |
| 审查捕获执行及设备观察 | 没有捕获期间 AI/OCR/PDF 或持续录音/录屏 | NOT RUN | — |

只有实际执行后填写 PASS/FAIL，附记录或隐私安全截图。模拟器或自动单元测试不能代填。
M0 gate 结论目前：**NOT RUN**。完整性能门槛、50 次压力和 PDF 在后续里程碑验证。
