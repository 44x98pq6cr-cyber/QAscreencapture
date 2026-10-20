# BugNote UX 工作基线

完整旅程和 S01–S10 等页面规格以 [SCOPE.md](SCOPE.md) §4–5 为准；不是空白产品访谈。

M0 唯一流程：在测试 App → 系统截图 → 系统听写 → Save BugNote Issue → durable inbox → 用户继续测试 → BugNote 临时列表核对原图/原文。
系统是否前台切换、是否能返回原 App、取消听写是否终止 Shortcut，均待真机验证。
若系统取消使后续保存无法执行，必须记录并提供截图导入/Share Sheet 等保留路径，不能宣称已自动保存。

正式导航：Projects | Sessions | Settings；Quick Capture 为无活动会话的收件箱。
每个正式页面覆盖空/加载/错误/成功与权限不可用状态；中文/英文、深色、Dynamic Type、VoiceOver 一并设计。
M0 完成前不开展完整视觉系统实现。`ui_designer` 后续产出 `docs/DESIGN.md` 与必要 tokens；目前没有已选定的视觉方案。
