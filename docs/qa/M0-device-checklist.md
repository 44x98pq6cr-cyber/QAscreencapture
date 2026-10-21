# M0 真机验证表 — NOT RUN

本表仅准备真机步骤；本机具备 Xcode，但尚未完成真实签名/设备配置，未执行下面任何设备测试。历史自动测试与静态构建不能代替本表。M0 业务源码仅在本机工作区，未混入 UI/UX PR。M0 gate：**NOT RUN**。不得将文档、单元测试、模拟器或旧报告填写为真机 PASS。前置配置见 [ShortcutSetup.md](../ShortcutSetup.md)。只验证 M0 最小 App/Intent/inbox/viewer/Files fallback，不要求 M1 的项目/会话、Share Extension、Photos picker 或编辑页面。

## 执行环境与证据标识

| 字段 | 本次记录 |
| --- | --- |
| 日期/时区、操作者、证据来源（本人/用户执行） | NOT RUN；Australia/Melbourne |
| 代码 commit、工作区改动/内容指纹 | 设备执行前填；不能只填旧 HEAD |
| Xcode/SDK build、App build | NOT RUN |
| iPhone 型号、iOS 版本及 build | NOT RUN |
| Bundle ID / App Group 配置是否匹配 | NOT RUN；不记录证书/私钥/凭证 |
| 签名安装结果、Intent 可发现性 | NOT RUN |
| 系统语言、地区、听写 locale、网络 | NOT RUN |
| 触发器、保护壳、锁屏状态 | NOT RUN |
| Shortcut 版本/动作顺序/变量映射证据 | NOT RUN；区分三动作主链和 Safe 保图链 |
| 测试 App/版本及无敏感编号页面 | NOT RUN |
| 证据保存位置 | 执行前填隐私安全目录；不提交真实截图、转写或用户内容 |

状态使用 PASS / FAIL / BLOCKED / NOT RUN / SKIPPED。前置缺失可记录 BLOCKED 及原因；未执行的下游用 NOT RUN。SKIPPED 仅用于明确不适用项目，例如设备无 Action Button，写明原因。每次执行保留代码标识、步骤、预期、实际、证据路径；实际栏为空不能通过。

## 前置与一次真实跨 App 捕获

1. 在真实 iOS 27+ iPhone 安装当前最小 BugNote，开发者配置匹配的签名与 App Group。首次打开，确认 viewer 空状态可用。记录环境和初始 issue 数 `N`。
2. 按指南建立三动作主链。记录实际动作名称、`Screenshot` 的图片变量来源、`Transcript` 的听写变量来源、`Capture UUID` 默认留空；不添加 AI/OCR/PDF/录制。先核对真实名称与类型再运行，不猜 UI。
3. 把完整 Shortcut 分别配置到可用的 Back Tap / Action Button；不要把仅保存 Intent 或系统截屏动作当成完整链。支持的触发器独立验证，不支持写 SKIPPED。
4. 打开无关测试 App，页面显示 `M0-S01` 等无敏感标识。用选定触发器运行；听写“样本一，购物车按钮第一次点击无响应”，按设备实际选项结束听写。不要把口述预期当成识别原文，逐字记录系统输出。
5. 记录 UI 时间顺序与最终前台 App；打开 BugNote 核对该截图确为 `M0-S01` 且没有听写 UI、原文等于系统输出、返回 UUID 与条目一致、条数为 `N+1`。若返回后暂不可见，记录刷新/等待动作，不掩盖问题。
6. 只有确认持久保存后才记录成功。终止并重新打开 BugNote，复核图文和 UUID。手动返回测试 App 的操作照实记，不承诺自动返回。

| 项目 | 预期 / 通过条件 | 结果 | 实际/证据 |
| --- | --- | --- | --- |
| AC-M0-01/02 安装、App Group、Intent | 真机可发现动作，返回发生在 durable ready 保存后；viewer 可读 | NOT RUN | — |
| AC-M0-06 截图顺序 | 真实测试 App 图在听写 UI 前取得；图文正确 | NOT RUN | — |
| AC-M0-02/05 重新打开 | 已确认保存内容仍在，原图/原文/UUID 不变 | NOT RUN | — |
| AC-M0-07 实际返回 | 记录每段前台 App、系统提示、是否手动返回；不要求虚构自动切换 | NOT RUN | — |

## 一次 + 连续十次配对记录

先完成上面 S01，再独立完成 R01–R10。每次测试页面显示同编号标记并改变一处可见内容；说不同原文，交替中文/英文。只将无敏感合成内容填表。每次原文以实际系统听写结果为准，识别错误与保存错配分开记录。十次运行开始条数 `B`、结束条数必须 `B+10`；十个不同 UUID，各只对应一张正确截图和一条完整原文，零缺失/重复/错配。单次或十次失败都不通过 M0 gate；修复后新建带代码标识的独立运行记录，不覆写失败证据。

| 运行 | 图中标识 | 口述测试句 | 实际听写原文/保存原文一致 | Capture UUID | 条数增量/重复/错配 | 前台变化及返回操作 | 结果/证据 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S01 | M0-S01 | 样本一，购物车按钮第一次点击无响应 | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R01 | M0-R01 | 一号，列表最后一行显示不全 | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R02 | M0-R02 | Two, the search field loses focus. | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R03 | M0-R03 | 三号，旋转后按钮遮住标题 | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R04 | M0-R04 | Four, the filter badge shows the wrong count. | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R05 | M0-R05 | 五号，返回后滚动位置被重置 | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R06 | M0-R06 | Six, the keyboard covers the save button. | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R07 | M0-R07 | 七号，错误提示重复出现两次 | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R08 | M0-R08 | Eight, the loading indicator never stops. | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R09 | M0-R09 | 九号，深色模式下文字看不清 | 待测 | 待测 | 待测 | 待测 | NOT RUN |
| R10 | M0-R10 | Ten, the counter resets after returning. | 待测 | 待测 | 待测 | 待测 | NOT RUN |

对每次展开记录以下顺序：触发时间/前台 App → 图像取得 → 听写 UI/权限 UI → 听写完成 → Intent 成功或错误及 UUID → 结束前台 App → 用户返回测试 App 的方式。仅为观察顺序，不从感觉推算 P95。证据拍摄若用屏幕录制需单独说明是 QA 取证；不能把 QA 录制说成产品捕获路径能力。

## 失败、恢复与降级矩阵

所有用例用新编号页面和隔离数据；恢复后逐图逐文核对，不能只看数量。低空间测试只在授权的专用测试 iPhone/受控故障注入环境执行；不填满日用设备、不删用户数据。没有可控条件就保留 NOT RUN，单元故障注入另列证据，不能冒充物理低空间测试。

| ID / AC | 可复现步骤 | 预期与必须记录的实际行为 | 结果/证据 |
| --- | --- | --- | --- |
| F01 / 04 空文 | 复制主链，用显式空文本替换听写，向 Transcript 传空；另点 Import screenshot/导入截图，选择本地 PNG 后自动空文保存 | 保存截图、原文为真正空串，viewer 有 Needs description/待补充描述；记录 Shortcuts 是否额外追问空值 | NOT RUN |
| F02 / 04 取消主链 | 记录初始数；运行三动作链，截图后在听写 UI 取消 | 记录是否整个 Shortcut 中止、Intent 是否调用、是否丢图；没有预先安全副本不得宣称自动保图；失败如实列入限制 | NOT RUN |
| F03 / 04 Safe 取消保图 | 运行 Safe 链，先确认本地 Files 安全副本可打开，再在听写 UI 取消；核对是否已保存 issue，未保存才导入该副本 | 取消即使中止链，已落盘文件仍在；M0 Files 导入保存空文且重启可读；未导入前不称 BugNote 已保存 | NOT RUN |
| F04 / 04 拒绝权限 | 保存原权限状态；在可控首次提示/系统设置拒绝实际相关听写权限，运行 Safe 链；结束后恢复原设置 | 记录系统实际权限名称、提示、链是否中止；可用同一安全副本导入，无假成功；不能以空文测试代替拒绝 | NOT RUN |
| F05 / 08 离线/locale | 仅在测试 iPhone 按可恢复方式断网，记录 Wi-Fi/蜂窝状态；分别测实际中英 locale；再用本地 Files 空文/手写文本保存 | 记录真实听写支持/失败；本地截图/文本保存不依赖 AI/网络。听写失败用手写/空文，不声称所有语言离线识别 | NOT RUN |
| F06 / 05 终止/重启 | 成功响应后终止 App 并重开；另在受控写入中断条件终止后重开，记录中断位置 | 已成功项完整恢复；部分 staging 不作为成功项；记录 ready 导入时机，不能仅通过“没崩溃”判断数据完整 | NOT RUN |
| F07 / 03 同 UUID 重投 | 测试 Shortcut 使用一个固定合法 UUID、同一 Files 图像、相同文本，执行两次；再次重启核对 | 同入口与同 payload 仅一条、同 UUID；重跑“重新截图/生成新 UUID”不是重复投递测试 | NOT RUN |
| F08 / 03 UUID 冲突 | F07 的固定 UUID 保持不变，改文本或图片后再发 | 明确失败、不覆盖原文原图、不另造 UUID 绕过冲突；保留原条目 | NOT RUN |
| F09 / 05 低空间 | 受控真机低存储或指定阶段故障注入；依次触发安全副本和 Intent 保存；记录失败阶段 | 写失败无成功响应、不暴露残缺记录；先前已保存项不丢失；安全副本本身失败时不继续假定保图成功 | NOT RUN |
| F10 / 05 无效文件/取消导入 | 受控传非支持类型；取消 Files picker；再导入合法文件 | 无效类型拒绝，取消不新增条目；合法 PNG/JPEG/HEIC 可重试；所有原有记录不变 | NOT RUN |
| F11 / 06–07 后台/触发器 | BugNote 在后台/终止后，测试 App 前台；分别用 Back Tap 与支持机型的 Action Button | 记录实际运行/前台切换/系统限制；不保证 background 配置等于系统不会打开 App；锁屏行为独立记录 | NOT RUN |
| F12 / 08 Efficient 捕获 | 审查实际 Shortcut 与代码调用路径；设备观察捕获流程和权限提示 | 无捕获时 AI/OCR/PDF/持续录音录屏/相册轮询；听写结束后不继续录音；代码审查与设备观察分别提供证据，不由 UI 感觉证明能耗 | NOT RUN |

F07 的重复只测同一入口、同一个请求。将一个成功 Shortcut 捕获再经 Files 重新导入可能是新捕获，不能宣称跨入口按图像去重；以实际协议为准。空文原始转写不可变，M0 不提供补写原始转写；后续编辑属于 M1。

## 动作名称、触发器与实际返回记录

| 核验项 | 实际名称/值/观察 | 状态 |
| --- | --- | --- |
| iOS 27 Take Screenshot / Dictate Text / Save File | 待设备填中英文实际显示、输出类型、参数 | NOT RUN |
| Dictate Text 的语言与停止选项 | 待填；不要猜存在某个停止模式 | NOT RUN |
| Save File 本地目录、命名、覆盖与询问开关 | 待填，确认不同捕获不覆盖；本地可读 | NOT RUN |
| BugNote Save BugNote Issue 参数 | 代码契约 Screenshot: IntentFile；Transcript: String 默认空；Capture UUID: 可选合法 UUID 字符串；实际发现/显示待测 | NOT RUN |
| Back Tap 系统路径/手势 | 待填；已选完整 Shortcut，记录误触/漏触 | NOT RUN |
| Action Button 系统路径/触发方式 | 待填；无硬件则 SKIPPED + 型号 | NOT RUN |
| 首次权限状态完成后的最终前台 App | 待填，包括所有手动返回操作 | NOT RUN |
| 已授权状态、取消、拒绝后的最终前台 App | 分情况填，不能互相代替 | NOT RUN |
| Files 导入系统 picker 与 App 按钮实际名称 | 待填 | NOT RUN |

## AC 结论与 M0 gate

| AC | 本表证据 | 当前结论 |
| --- | --- | --- |
| AC-M0-04 空文/取消/拒绝保图 | F01–F04，包括 Safe Files fallback 的实际恢复 | NOT RUN |
| AC-M0-06 真截图先于听写 | S01 + 原图/UI 顺序证据 | NOT RUN |
| AC-M0-07 十次配对及实际返回 | R01–R10，唯一 UUID、基线/最终数量和逐项图文复核 | NOT RUN |
| AC-M0-08 Efficient/离线降级 | F05/F12，代码路径审查与设备证据区分 | NOT RUN |
| 关联 AC-M0-02/03/05 | 重启、重复、冲突、低空间/中断 | NOT RUN；单元结果另见 QA 报告 |

门槛：当前代码完成一次真实跨 App 捕获与独立十次连续配对，且失败路径/真实返回和可用 fallback 有证据，才可评估 M0。未具备真机、签名或 SDK时记录 BLOCKED/NOT RUN，不推进完整 M1/M2 界面。完整 P0 的 50 次压力、项目/会话、Share Extension、PDF、性能与 TestFlight 均不在本表中宣称完成。
