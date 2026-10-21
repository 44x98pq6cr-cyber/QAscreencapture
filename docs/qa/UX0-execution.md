> **UX0历史证据，当前已进入UX1重做。** 用户指出多会话结构、首页结束入口和按钮显著性不满足需求；旧PASS仅对应当时的定义/有限原型，不代表用户体验审批通过。当前决定见 [UX1反馈](../ux/revision-02.md)。完整旧版快照为 Git `64e2c85`。

# UX0 本轮执行记录

日期：2026-10-21（Australia/Melbourne）。执行对象是**内存流程模型与浏览器原型**，不是 iOS App。用户已选择本人先走核心任务、后续扩展受测者；本轮没有真实用户任务结果，也没有用户 UX 批准。

## 版本与环境

- UI 上传基线：`44f41d097564111782ae71a3a3921b5f38e107bb`；当前 UX 文件以 [UX0-source-manifest.json](../ux/UX0-source-manifest.json) 逐文件 SHA-256 冻结，并随同一 PR 提交。
- 本机 Node `v24.21.0`；内置 assert，不加第三方依赖。
- 浏览器：Codex in-app browser，通过 CUA 实际点击／输入／选择控件，使用虚构项目 Alpha、会话 Session A、虚构结账图和中文笔记。
- 原型服务绑定 `127.0.0.1:8765`，不发布到互联网。重连时临时本地服务曾退出、旧 tab 重载失败；重新启动后 HTTP 200，创建全新同源 tab 已实际显示欢迎入口。不修改网络或浏览器安全设置。
- 没有启动模拟器、修改签名或安装真机 App；不读取用户截图、不调用麦克风、不生成或发送真实文件。

## 自动模型与静态结果

| 检查 | 实际结果 | 证据／含义 |
| --- | --- | --- |
| `node scripts/check-ux-prototype.mjs` | **26 passed / 0 failed** | [原始输出](runs/UX0-20261021/model-checks.txt)。路由冻结、重复/冲突、取消、低空间、草稿、删除、报告快照与语言配置的内存状态契约 |
| `node --check docs/ux/prototype-model.mjs` | PASS | JavaScript 语法，退出码 0 |
| `node --check scripts/check-ux-prototype.mjs` | PASS | JavaScript 语法，退出码 0 |
| QA CSV 文档完整性 | PASS | 72 个唯一case；前置/步骤/预期/方法齐全；全部 NOT RUN，evidence/actual_result/run_id 为空。不是72个案例执行通过 |
| UI v2 源码 manifest 复核 | PASS | 58 项 SHA-256 与原静态验证快照一致；未因新增 UX 资料改 UI 实现 |
| 团队文件检查 | PASS | `python3 scripts/validate-team.py`；7角色/6核心skills路径；另有2视觉skills |

模型没有磁盘、真实图片、线程、系统动作或 PDF 渲染；模拟低空间与删除不能证明真实持久化或文件保护。独立审查者还分别重跑模型并对主要已修问题作直接回归，见 [独立报告](../reviews/UX0-review.md)。

## 实际浏览器走查

以下 8 组路径均由主会话操作并观察可见结果；只标记原型范围 PASS。没有用源代码 grep 或模型断言代替浏览器交互。

| ID | 实际步骤与可见结果 | 结果／证据 |
| --- | --- | --- |
| B01 | 欢迎→开始使用；填 Alpha / Session A、输出中文；创建后进入设置指南，明确真实 Shortcut NOT RUN | PASS（原型）；[最终可进入的欢迎入口](runs/UX0-20261021/browser-ready-for-review.png) |
| B02 | 写中文观察→勾模拟空间不足→首接收；显示固定 Session A / c3；写入失败明确“未保存”且保留输入；取消故障后相同请求重试成功 | PASS（原型）；[低空间](runs/UX0-20261021/browser-low-space.png) |
| B03 | 成功页再次投递同 UUID→进入会话；问题数仍为1，默认 Unset | PASS（原型）；同 UUID 异内容另由模型及独立断言覆盖，未在浏览器伪造注入 |
| B04 | 详情改观察→切 Sessions；出现保存并离开／放弃／继续；点保存并离开后列表可见新观察，后续报告仍显示原始笔记 | PASS（原型）；[三选守卫](runs/UX0-20261021/browser-unsaved-guard.png) |
| B05 | 从会话进入 Export，继承中文；改 US Letter；模拟生成失败后仍保留设置；再生成 v1，显示对应图文和原话 | PASS（原型）；无真实 PDF 文件或分页验证 |
| B06 | 模拟分享→取消→返回仍有 v1；编辑 issue 后旧版列表标“有更新，旧版本”；再分享需确认旧版／重生成／取消 | PASS（原型）；[旧版守卫](runs/UX0-20261021/browser-stale-report.png) |
| B07 | 删除 issue 先列出含它的1个本地报告及外部副本边界；取消后仍有1问题/v1；再确认后0问题、无报告、Export禁用 | PASS（内存样例）；[删除范围](runs/UX0-20261021/browser-delete-scope.png)。没有删除真实用户文件 |
| B08 | 确认结束会话→无活动；再次模拟截图→选择听写导致系统中断；明确未保存且提供有副本恢复／无副本重截图；选择有副本模拟导入后进入 Quick Capture，1条 Needs description/Unset | PASS（情境模拟）；[中断说明](runs/UX0-20261021/browser-dictation-interrupted.png)、[Quick Capture](runs/UX0-20261021/browser-quick-capture.png)、[最后DOM](runs/UX0-20261021/browser-final-dom.txt) |

该次走查结束前读取浏览器 error 级日志，返回 `[]`。这仅表示工具该次可读取日志中没有 error，不是对所有浏览器／运行环境的保证。为用户打开全新欢迎入口并标记保留，未保留测试者个人数据。

## 审查修复及剩余范围

独立 R1/R2 发现6项：UUID异内容被误当成功、缺保存并离开、缺删除旧报告路径、删除与在途durable素材边界、保图用例缺安全副本前提、默认项目与捕获路由歧义。已分别修订原型、流程和案例，并交独立复核。具体关闭证据及限定结论见审查报告。

原型尚未覆盖项目完整 CRUD／归档、会话删除、全部批量移动／排序／复制、完整标注工具／缩放／旋转／redo、真实进程中断恢复／权限／PDF分页。72条 P0 用例都保持 NOT RUN，等待各阶段实际实现和对应资源；上述模型／浏览器子集不回填为这些实现案例 PASS。

原型中“首接收”等实验控件用于解释状态与风险，不是最终原生产品按钮。不得用 agent 操作耗时宣称用户效率、满意度或“体验优秀”。用户必须亲自执行 U2/U3/U4/U6，记录理解、错误与反馈后批准具体版本；正式 App 仍需真人复验。

## Gate 结论

- G0：视觉基线已由用户认可。
- G1：由独立报告给出规格审查结论，仅适用于定义完整性与逻辑，不是实现验收。
- G2：模型26项及上述浏览器8组路径 **PASS（已覆盖的原型范围）**；未覆盖范围如上。
- G3：用户本人关键任务 **NOT RUN**；正式 UX **未批准**。
- G4：未开放；还缺 G3、M0一次＋10次真机gate以及正式开发切片授权。
- G5：iPhone／Shortcuts／真实语音／持久化／PDF／双语运行／VoiceOver／Dynamic Type／性能／发布均 **NOT RUN**。

审批材料见 [一页审批单](../ux/signoff.md)。已做的检查与计划中的检查分开记录，合并此资料PR也不代表允许绕过 gate。
