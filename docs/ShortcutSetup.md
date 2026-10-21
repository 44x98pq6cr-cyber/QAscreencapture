# QAClipbook M0 Shortcut 设置与恢复（原 BugNote）

此处记录本机 M0 工程的手工验证方案；M0 业务源码未包含于当前 UI/UX 上传，后续使用对应实现与实际签名配置执行。

状态：**真机 NOT RUN**。本指南是可执行的手工设置和验证方案，不是已安装的 Shortcut，也不证明系统允许后台运行或自动返回原 App。M0 仅最小 viewer、保存 Intent 和 Files 导入；项目/会话、Share Extension、Photos picker、编辑、AI 和 PDF 属于后续里程碑。

## 安装前检查

- 使用实际 iOS 27+ iPhone；安装按仓库说明构建和签名的 BugNote。Bundle ID、App Group 占位符必须由开发者替换为自己获授权的配置；App 和 Intent 必须使用同一有效 App Group。
- 先打开 BugNote 一次，再在 Shortcuts 搜索 BugNote 的 `Save QAClipbook Issue`。找不到动作、签名或 App Group 不可用时，记录错误并停止；不要把创建了 Shortcut 当作保存成功。
- 准备无敏感内容的测试 App，显示可区分的页面编号。M0 所有捕获进入临时收件箱，不要求创建完整项目/活动会话。
- 系统听写权限只在首次调用相关动作时按系统提示处理；Shortcut 提供的图片不需要 BugNote 申请全相册权限。不要为解决失败而开放不相关权限。

## 主流程：先截图，再听写，再保存

在 Shortcuts 新建 `BugNote M0 Capture`，按以下顺序添加动作。动作中英文名称是搜索提示，**实际 iOS 27 名称、参数、默认值和变量类型须在真机记录后确认**。Apple 文档描述了动作组合模型，但不证明这条链在目标设备上的行为。[Apple Shortcuts 指南](https://support.apple.com/en-us/HT208314)

| 顺序 | 动作 / 搜索提示 | 手工变量映射与验证 |
| --- | --- | --- |
| 1 | Take Screenshot / 截屏（待核验实际名称） | 保存此动作输出为独立图片变量 `CapturedScreenshot`，不要引用“最近照片” |
| 2 | Dictate Text / 听写文本（待核验） | 选测试语言，记录实际停止听写选项；输出为 `OriginalTranscript` |
| 3 | Save QAClipbook Issue（BugNote 动作） | 图片明确选择第 1 步输出；原文明确选择第 2 步输出；不要让系统自动把最近动作输出同时填到两个参数 |

BugNote 动作的代码契约见本页末尾“实现参数”。图片应作为系统传递的图像文件输入，Intent 保存其收到的压缩字节，不在 Shortcut 中添加裁剪、转码、OCR、AI、PDF 或录制动作。若系统隐式转换，记录实际文件类型；不能据此声称字节与截图源编码完全一致。

先在编辑器检查变量连线，再在无关测试 App 中通过配置的触发器运行。**在 Shortcuts 内点运行只用于排错，不能替代跨 App 验证。** 说一句带编号的句子，例如“样本一，购物车按钮第一次点击无响应”。结束听写后，记录系统提示，再打开 BugNote 核对原图内容、完整原文、capture ID 与条数。以原图中没有后出现的听写界面证明顺序；动作顺序截图本身不等于结果证明。

不在 Intent 之前放置“Bug saved / 已保存”通知。成功响应的含义必须限于代码实际完成的持久保存；viewer 列表可见与正确配对仍需核对。M0 不宣称 P95 或能耗达标。

## 取消与拒绝：先保护图片，再尝试听写

系统取消/拒绝听写可能终止整个 Shortcut；第 3 步可能根本没有调用。Intent 允许空文 **不等于** 能接收到系统取消。不要用“取消后会自动保存”作说明，也不要假定 Take Screenshot 输出自动出现在 Photos。

为验证 AC-M0-04，复制主 Shortcut 为 `BugNote M0 Safe Capture`，采用以下保图路径：

1. `Take Screenshot` → `CapturedScreenshot`。
2. 添加系统 `Save File / 存储文件`，将 **同一张截图** 保存到预先选定的 **On My iPhone / 我的 iPhone** 本地测试目录（例如 `BugNote-M0-Recovery`）。每次使用不同文件名，禁止覆盖上一张图；实际命名/文件夹/覆盖设置须真机核验。初次允许显示保存选择器，实际确认本地文件已写入后，才继续听写。Apple 将 Save File 列为文件保存动作；本地目录可选性及具体选项仍待目标设备验证。[Apple 文件动作说明](https://support.apple.com/en-gb/guide/shortcuts/apdaf74d75a5/9.0/ios/26)
3. `Dictate Text` → `OriginalTranscript`。
4. `Save QAClipbook Issue`；图片继续引用第 1 步，不引用听写结果；原文引用第 3 步。

若第 2 步不能可靠落盘，**停止把此路径称为可用 fallback**，记录限制。先使用系统硬件截图并确认已存为本地图像文件，再导入 BugNote；不要改用尚未实现的 Share Extension。系统截图方法和保存行为以 [Apple 截图指南](https://support.apple.com/guide/iphone/take-a-screenshot-iphc872c0115/27/ios/27) 及该设备实际设置为准。

取消听写/拒绝权限后：

- 先记录 Shortcut 是否中止、是否出现保存成功、BugNote 是否已出现 issue；已保存就核对 ID，避免再次导入造成新 capture。
- 若 Intent 未运行，在 Files 确认安全副本可打开。打开 BugNote，点 `Import screenshot / 导入截图`，选择这张本地 PNG/JPEG/HEIC 图片；选择后自动以空原文保存，没有额外的备注或 Save 表单。核对原图与 `Needs description / 待补充描述` 状态。要手写文本，使用下文的替代文本 Shortcut；M0 Files 导入不能补写原文。
- **文件在 Files 中不等于已在 BugNote 保存**。核对 viewer 与重启结果前保留副本；副本不会自动清理。
- 未在听写前建立安全副本时，可能无法恢复原截图。应记录为保图失败，返回测试页面重新截图，不能把新截图当作恢复了旧截图。

空文单独测试：复制主链，临时以空的文本变量替代 Dictate Text，向 Intent 显式传空字符串。若 Shortcuts 会强制询问/拒绝空值，记录真实行为，并通过 Files 导入的空文路径验证 App；不要说成取消链已覆盖。手写文本 fallback 同理以系统文本输入替代听写，截图仍先取得。此编辑后的 Shortcut 与正式听写链分别记录。

## Back Tap 配置

在 iPhone 的 Settings / 设置 → Accessibility / 辅助功能 → Touch / 触控 → Back Tap / 轻点背面，选择 Double Tap / 轻点两下或 Triple Tap / 轻点三下，在 Shortcuts 区域选择上面创建的 **完整 Shortcut**。不要仅选择系统 Screenshot 动作，或只选缺少图片输入的 BugNote 保存 Intent。[Apple 配置步骤](https://support.apple.com/en-mide/guide/shortcuts/apd897693606/ios)

返回测试 App，按选定次数轻点，记录是否触发、系统 UI、截图内容和完成后的前台 App。记录设备型号、保护壳、选定手势和误触/漏触；不承诺所有设备状态都能成功。验证后恢复自己更改的设置。

## Action Button 配置

仅在设备实际具备 Action Button 且设置可选时执行：Settings / 设置 → Action Button / 操作按钮 → Shortcut / 快捷指令 → Choose a Shortcut / 选取快捷指令，选完整 `BugNote M0 Capture`（取消测试选 Safe 版本）。Apple 提供这一系统配置入口；支持情况以设备为准。[Apple 配置步骤](https://support.apple.com/guide/shortcuts/run-shortcuts-with-the-action-button-apdfea15680b/10.0/ios/27)

回到测试 App，按设备系统说明触发，独立记录与 Back Tap 相同的证据。无该按钮填 **SKIPPED：设备不支持**，不能用 Back Tap 的结果代填 Action Button PASS。

## 返回测试 App：只报告实际观察

M0 不主动猜测原前台 App，也不使用 URL scheme 强制跳转。每次记录：触发前 App → 截图时 App → 听写 UI/权限提示 → 保存时是否打开 BugNote → 结束时前台 App。若系统保留原 App，写明此次观察；若停留在 Shortcuts/BugNote，使用 App 切换器手动返回，记录增加的操作。不要写“自动返回”作为通用能力。拒绝、取消、首次授权、已授权状态分别测。

## 实现参数与待核验清单

实现参数经 iOS 工程角色确认，代码落地与构建结果另见 QA 报告；所有系统显示与设备行为仍 **NOT RUN**：

| 项目 | M0 契约 / 待填实测 |
| --- | --- |
| 自定义动作标题 | `Save QAClipbook Issue`；真机是否可发现、中文实际显示待核验 |
| 图片、原文参数 | `Screenshot: IntentFile`（PNG/JPEG/HEIC）；`Transcript: String` 默认 `""`，原文不修剪/改写；实际本地化显示待真机核验 |
| Capture ID | `Capture UUID: String?` 默认空，空值新建 UUID；非空必须是合法 UUID，否则拒绝。同 UUID 同入口同图文/类型/metadata 才幂等，内容不同报冲突；成功返回 UUID 字符串，在 durable ready 后才返回 |
| Files 导入入口 | `Import screenshot / 导入截图` → 系统 Files picker → 选择图像后自动空文保存；列表 `Refresh / 刷新` 可重试导入 inbox；无备注编辑/显式保存表单 |
| 系统动作 | Take Screenshot、Dictate Text、Save File 的真实名称、输入输出类型、听写语言/停止选项、文件目录权限与防覆盖选项均待真机核验 |
| 系统行为 | 取消是否中止、权限拒绝、未锁定/锁定、离线 locale、后台/返回行为、保存提示全部待测 |

执行与证据表在 [M0 真机检查表](qa/M0-device-checklist.md)。本页可作为操作说明，不能代替 AC-M0-04、06–08 的真机证据。
