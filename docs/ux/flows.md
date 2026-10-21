# QAClipbook UX0 流程与状态

版本：2026-10-21 · **待R1/R2及用户审批**。索引/AC在[UX.md](../UX.md)，权衡在[decisions.md](decisions.md)。本文件描述未来P0，不是现有M0或内存原型的能力声明。系统步骤均待真实iPhone核验；当前 **NOT RUN**。

## F01 首次使用与日常入口 · AC-UX-01、02、11

```mermaid
flowchart TD
  W[欢迎 · 本地保存及按需捕获说明] --> C[创建项目与会话 · S02]
  W --> I[暂不建会话 · 导入Quick Capture]
  C --> V{名称有效且保存成功?}
  V -->|否| E[保留表单 · 就地纠正或重试]
  E --> C
  V -->|是| M[捕获方式 · 推荐Shortcut及替代入口]
  M --> G[手动设置指南 · 可跳过]
  G --> T[测试捕获 · 不含私人内容]
  T --> K{原图原文已正确保存?}
  K -->|是| A[活动会话 · 返回测试说明]
  K -->|否或取消| H[具体错误与fallback · 可继续导入]
  H --> G
  H --> A
  I --> Q[Quick Capture]
```

首屏说明“本机保存、无账号、按需捕获”，不要求开发者账号或AI。项目名必填，版本/测试者可选；会话名默认可编辑时间，输出语言可见但高级选项折叠。取消未修改表单直接返回；修改后保存草稿/放弃/继续。创建失败不清输入；已有Active需确认暂停再开始。跳过Shortcut不标为设置成功；状态分别为“未设置”“尚未测试”“最近一次测试成功（时间）”“需要重测”，仅用户完成核验后更新，不能凭按钮点击断言连接可用。

指南无有效可分发Shortcut时仅显示手工步骤，不提供假安装按钮。Back Tap在系统设置配置、Action Button仅支持设备可选；应用不自动改系统设置。测试后用户核对图文；“返回测试”提示通过系统App切换器返回，不能通用猜测原App。日后进入S01优先活动会话；无活动显示新会话及Quick Capture；不强制重复欢迎。

## F02 跨App捕获、取消与目的地 · AC-UX-03、04、12

```mermaid
flowchart TD
  A[无关测试App前台] --> B[系统截图先发生]
  B --> C[可选已验证的本地安全副本]
  C --> D[系统听写]
  D -->|有文本或可传空文| E[Save QAClipbook Issue首次接收]
  D -->|系统中止后续动作| X[未到保存动作 · 不声称已保存]
  E --> F[固定capture UUID/接收时刻/目的地]
  F -->|目标可写| G[校验并写staging]
  F -->|目标无效/删除屏障| U[未保存 · 明确选择新操作或取消]
  G -->|原子commit| H[已保存 · importer待整理或完成]
  G -->|失败| Y[未保存 · 同UUID/原路由重试]
  H --> I[用户继续测试 · 实际前台行为待测]
  X --> J{安全副本可打开?}
  J -->|是| K[Files/Share导入同一原图 · 空文待描述]
  J -->|否| L[明确无法确认保图 · 回测试页面重新截图]
  Y --> Z[保留可用输入/安全副本 · 重试或导入]
```

主链：Take Screenshot→Dictate Text→Save QAClipbook Issue。动作实际名称、参数连线、后台/返回行为以[ShortcutSetup](../ShortcutSetup.md)及M0检查表真机记录。听写前建立本地安全副本的方案也必须测试，不能假定Take Screenshot输出自动进Photos，或取消后会调用保存。副本未验证就不称可用恢复。安全副本由用户核对成功导入后自行决定删除，不自动清理，也不偷偷加入相册。

| 时刻/条件 | 路由和素材处理 | 可观察结果/出口 |
| --- | --- | --- |
| 系统截图后、首次接收前切Active A→B | 尚未冻结；无显式有效session hint时按首次接收时B | 保存结果显示B名称；不说按截图时A保存；可在复核移动 |
| 首接收时有效显式session hint A | 固定A，不取B；记录hint和接收时刻 | 确认A目的地；非Active也允许明确指定未归档会话；hint无效则暂停询问，不改投B |
| 首接收时无Active或Paused | 固定Quick Capture；不阻塞保图 | “已保存到Quick Capture”；日后分配 |
| 已固定A，等待提交时切Active B或暂停/结束A | 同UUID仍为A，不改投B | 原目的地+“会话状态已变”；Finished仍可接受已冻结事务 |
| 已固定A尚未commit，A后来归档 | 暂停该请求，不自动转存；允许返回恢复原会话，或显式选择新捕获到Quick | 清楚显示“尚未保存”；原hint可见；已commit包仍属于归档A |
| 已固定A，A删除中/已删/不存在 | 已commit包按F05删除范围清除，不转Quick；未commit请求停止，不报成功 | 有Deleting/最小墓碑依据才说已删，否则说“找不到原会话，此次捕获未保存”；用户可从仍可用输入显式新捕获到Quick/取消；不自动复活 |
| 重试同UUID/同图文来源 | 查既有事务；沿用原ID/原目的地；若已删除则终止旧事务 | 已存返回原结果；pending继续；已删明确已删除，不重建、不改存Quick |
| 重试同UUID不同内容 | 冲突，保留输入和已存记录，不覆盖、不合并 | S10待修复，用户可明确以新捕获导入另一份 |
| 空文确实送达 | 原空文保存，不自动写“无问题” | Needs description；可之后编辑 |
| 系统拒绝/取消导致Intent不运行 | 无保存承诺、无假成功 | 找已验证副本导入；无副本就重截图并记录保图失败 |
| 低空间/无权限/图无效/写中断 | 提交前不报成功；保留实际可保留的临时文件和外部副本 | 重试同事务/重选；若系统结束导致内存输入丢失，不能声称原图仍在 |
| commit后App未开或importer失败 | ready包已保存；原图原文不能清理 | “已保存，待整理”；下次前台导入，失败项S10 |
| 锁屏/开机未解锁/受保护内容 | 系统能否截图/写入不能预先保证 | 明确错误/重试；不生成空白“成功”图或绕过保护 |

**路由边界**：优先级只为有效显式hint→Active→Quick；S08默认项目只预填新会话/手动入口，不参与后台路由。无效显式hint停止并询问；正常pending重试不重新解析Active。归档/删除不是静默降级理由，必须按上述规则及F05处理。捕获时间（来源真实提供时）与接收时间分开；无来源时间就标导入/接收时间，不编造测试App名称/版本。

## F03 Share / Photos / Files · AC-UX-05、06

1. 用户选入口：Share Extension由系统传图片；Photos/Files由系统picker选图。Shortcut传图不要求全相册授权。P0正式S04有预览与可选描述，不套用M0“选Files后直接空文保存”临时行为。
2. 校验类型/大小/可读性，单张显示预览与目的地（当前默认，可改）。多图Share/选择按显式批次呈现，每图独立capture UUID；不能把一段说明误配多张而不告知。共享备注明确“应用于所选全部图片”或逐图编辑，默认逐图核对。
3. 点Save首次接收/提交时冻结目的地，原图原文进同一inbox。保存中禁重复提交；用户取消等待不代表撤销已经durable commit，完成后应回报真实结果。多图显示每项已保存/失败，重试失败项复用其ID，绝不把成功项再存一遍。
4. 打字可空；点麦克风才申请实际所需权限。开始/停止/识别中状态明确，Stop停止采集后可继续识别；Retry录音需确认替换当前未保存识别稿，原图不变。音频默认不长期保留；如果具体Speech实现需临时文件，其清理和拒绝中断必须验证。
5. 全部提交后返回来路：Share由系统结束extension，App内回原会话/Quick Capture。保存完成不保证系统一定返回原App；实际行为NOT RUN。

| 分支 | 页面/反馈 | 素材与返回 |
| --- | --- | --- |
| picker取消且无选图 | 回原入口，无错误/无记录 | 不创建capture；源文件不变 |
| 已选图离开S04 | 保留为截图问题/放弃此次导入/继续 | 第一项正常保存再离开；第二项仅删本次未提交临时副本，不删Photos/Files源或已有issue |
| 文件失效/不支持/超上限 | 具体类型/大小说明，选择其他图 | 不建假issue；源不删；M0当前40MiB规则若延用需正式显示并测试 |
| 语音拒绝/不可用/离线失败 | 解释当前限制，不责怪用户；打字/仅截图 | 可用的部分识别作为编辑稿，原图保留；不承诺所有locale离线 |
| 图读取成功但提交失败 | 原预览与文本仍在，目的地/UUID可见 | 重试/保留外部副本，无法持久保留时明确风险；不报成功 |
| extension被系统杀死 | 尚未commit为未保存，已commit由下次importer继续 | 不能保证未提交内存稿恢复；用户源图仍可重新分享，先核对现有ID避免重复 |

## F04 详情、补充语音与标注 · AC-UX-06、08、11

S06/Quick Capture→S05（原列表上下文保存）→截图与紧邻描述→显式Save。严重度默认Unset，状态默认Open；用户可设low/medium/high/critical，文字与语义符号并存。实际/预期/步骤未知留空，不自动补故事。原始识别语言、原文只读；新补充语音标为追加说明，用户选择附加或替换编辑描述，不覆盖原始转写。保存同时记录编辑版本；冲突展示当前已存版和用户草稿，供选择/合并，不悄悄最后写覆盖。

```mermaid
stateDiagram-v2
  [*] --> Clean
  Clean --> Dirty: 修改字段
  Dirty --> Saving: Save
  Saving --> Clean: 完整保存成功
  Saving --> SaveFailed: 失败
  SaveFailed --> Saving: 同编辑事务重试
  SaveFailed --> Dirty: 继续编辑
  Dirty --> ExitGuard: 返回/切tab/手势/外部跳转
  SaveFailed --> ExitGuard: 离开
  ExitGuard --> Saving: 保存并离开
  ExitGuard --> Clean: 放弃修改
  ExitGuard --> Dirty: 继续编辑
  Clean --> Closed: 返回来路
```

“保存并离开”只有成功才执行原导航；失败留页。放弃仅恢复上次保存版；不删除原件。草稿恢复提示显示时间与对象，“恢复草稿/放弃草稿”；如来源已永久删除，不恢复成孤立对象，解释原对象已删除并允许明确另存新的编辑内容（图片是否可用必须按实际状态说明）。强杀恢复尚未实现/测试，NOT RUN。

S05→S09时先保留父页编辑草稿，不隐式提交描述。S09保存后回父页保留其余编辑，正式发布策略须是一个清楚的issue编辑事务：**标注在S09点Done保存到父级草稿，最终S05 Save才发布**。S09放弃仅撤销本次标注草稿，父页其它编辑不丢；S05放弃会一起放弃未发布标注。UI使用“Done / 完成”而非让人以为已经正式保存的“Save Annotation”，并显示“返回详情后保存更改”。

标注模型以原图坐标存储，显示缩放/旋转做变换；文字、箭头、圈、自由画可编辑，undo/redo有可读状态。Reset提示“移除此草稿中的全部标注，保留原图”；重做撤销可回退reset（若实现无法支持须明确且另审）。缩放/平移是视图状态不改原图，旋转展示与原始方向metadata不能导致标注漂移。加载/保存派生图失败不替换已有正式版或原图。VoiceOver/运动受限用户有选择工具、编辑标签与删除标注的可访问控件，不能只靠画布手势。

## F05 项目、会话、分配与删除 · AC-UX-03、07

| 操作 | 成功与约束 | 取消/失败/恢复 |
| --- | --- | --- |
| 项目建/重命名 | 稳定ID，名称必填；同名不合并，列表带上下文区分 | 失败保留输入；取消不建空项目 |
| 项目Archive/Restore | 隐藏于默认列表；素材及报告保留，归档列表可恢复；归档Active先确认暂停 | 失败不隐藏；新无hint捕获因无Active进Quick，已冻结未commit请求暂停而非自动转存；恢复不自动抢Active |
| 会话Start/Pause/Resume | 最多一个Active，切换先暂停确认；计时只反映状态，不是录制 | 取消切换保持原Active；状态写失败保留旧态 |
| Finish | 确认后Finished；可编辑/导出；若要重新激活用明确Resume并处理其它Active | 取消不结束；失败仍原态；没有“结束后图全清空”副作用 |
| Quick Capture分配/重新分配 | 选已有或新会话，预览目标与数量；保持captureID及原timestamp/source | 目标失效重新选择；失败项仍原处，成功数清楚；取消无移动 |
| 重排 | 明确进入重排模式，完成后保存顺序；VoiceOver替代上移/下移 | 失败留未保存顺序；取消恢复原序；不改issueID/图文配对 |
| 有意复制问题 | 确认创建一份独立问题，使用新身份并记来源，原件不被变更 | 创建失败不显示副本；不能把重复投递当复制 |
| Delete issue/session/project | 确认页列对象名、已存问题及已durable待导入/失败包数量、原图原文/标注/本地报告级联范围及不可恢复；披露会停止旧目标未提交请求；默认取消 | 取消无变化；Delete屏障与commit按下表定序；失败保留可见错误/实际残留并可重试，不回报全部删完 |
| Delete all local data | 二次确认精确范围：项目/会话/问题/原图原文/标注/ready或failed包/本地报告/默认目的地；与进行中保存协调，暂拒新写入 | 完成后空状态并重置有效默认；失败指出未完成，不伪称清空；外部Files/相册/已分享副本需用户独立管理 |

删除一个issue使已生成本地报告含该issue时，确认明确这些本地历史PDF也会被删除，避免“删了问题截图却还留旧报告”；其余问题可重新导出新版本。session/project级联删除关联本地历史报告。清理需保留最小必要、不含内容的幂等记录/墓碑防旧事务重投复活；这不是保留用户素材的回收站。真正Delete之后没有“Restore”按钮，恢复仅适用于Archive、未保存草稿、reset/undo与待导入修复。

### 删除与在途捕获：共同线性化边界（UXR-04修订）

“Delete屏障”指用户确认删除后，在同一可靠协调顺序中把目标标为Deleting并禁止旧请求再commit的持久边界；这不是仅在UI隐藏一行。实现的锁/事务/重启恢复仍待工程验证。确认时展示已知数量，执行中若先于屏障又commit一项，完成反馈必须显示实际删除总数；确认文字说明包含操作完成前已提交的关联捕获，不能声称固定计数后偷偷留下新项。

| 相对顺序/素材 | 必须结果 | 用户反馈/下一步 |
| --- | --- | --- |
| commit先于Delete屏障；已入DB或仍在ready/processed，或已提交后被隔离到failed | 实际归属A的完整durable原图/原文及派生物都纳入删除；importer不得转Quick留下，也不得之后补导复活 | 完成数量含未入库包；删除成功后同UUID显示已删除，不显示已保存 |
| 仅冻结A/未commit，Delete屏障先发生 | 拒绝继续向A提交；应用内该目标暂存副本按确认披露清理；没有durable成功响应 | 显示“原会话已删除，此次捕获未保存”；用户从仍可用系统/外部输入显式“新捕获到Quick Capture/取消”。新操作使用新ID并记原事务来源，不是自动重试 |
| 屏障后旧Shortcut显式指向已删A，或旧UUID再次投递 | 拒绝旧路由和旧事务；不能自动转Quick、忽略hint改投Active或重建A | 明确未保存/已删除；如有仍可用输入，由用户选择新操作 |
| 外部Photos/Files原图、Shortcut尚未送达的系统内存输入 | 外部副本不属于应用删除范围；系统临时输入不等于已保存，不承诺可恢复 | 删除确认告知外部副本需独立管理；安全副本可由用户主动重新导入；无副本就说明无法确认保图 |
| 先前已明确分配Quick的独立问题，只保留历史hint A | 实际归属Quick，不因历史hint关联误删；删除范围按实际归属及报告包含关系 | 确认解释只删实际归属A的数据；若要清全部用Delete all |
| 删除中崩溃/低空间/权限失败 | Deleting状态继续禁止旧写入；重启恢复删除，不把半删目标变Active，不把未完成当清空 | 显示删除未完成与重试，实际残留不能隐藏；新无hint捕获可进Quick但须独立新事务 |

永久删除确认补充：“包含已保存但尚未整理的捕获，以及应用内关联临时副本；尚未提交的旧请求将停止。若要保留其中素材，请取消删除并先导出。”这使用户的破坏性选择可审阅，同时不承诺删除应用之外的副本。上述各行需并发测试与设备重启验证，当前NOT RUN。

## F06 PDF配置、版本与分享 · AC-UX-09、10、12

S03/S06→S07。Quick Capture先选/建会话以固定项目/会话上下文；保留所有条目，包括空描述与Unset。配置：cover/summary、metadata（时间/状态/严重度）、large/compact截图、A4默认/Letter、Original/English/中文。模板语言与正文来源始终清楚；保留原文标记，人工报告稿可编辑但不回写原观察。

```mermaid
stateDiagram-v2
  [*] --> Configure
  Configure --> Empty: 0条
  Empty --> Configure: 返回复核并添加
  Configure --> Generating: 校验输入与空间 / 固定版本
  Generating --> Preview: 完整生成并保留文件
  Generating --> Failed: 缺图/低空间/写入失败
  Generating --> Configure: 用户取消 / 清理未完成临时文件
  Failed --> Configure: 设置/原件及旧版保留
  Preview --> Sharing: 系统Share/Save
  Sharing --> Preview: 成功或取消 / 文件仍可重开
  Preview --> Stale: 问题或顺序更新
  Stale --> Generating: 生成新版本
```

每条顺序截图→对应描述→用户提供的实际/预期/步骤，保留图比例；长文分页不截断，不用缩成难读小字代替分页；页码/日期清楚。生成时固定选定会话ID、问题ID顺序、编辑版本、语言/设置。生成中有用户可取消的进度，取消回设置，清理部分PDF不删源图/旧完整PDF。突然退出后只列完整报告，残留临时文件可安全清理。

缺图先列具体issue，默认阻止生成声称完整的PDF；修复/恢复后重试，不静默少一页。0条显示添加问题，不导出空白。50图按流式文件输出、受控内存；内存/性能是待测目标。低空间提示释放空间/重试，未成功不替换最新版本。已生成版保留至用户明确删除或相应本地数据删除。

预览后修改issue/重排/换语言会显示“此预览有更新”；可查看历史版本，但分享前明确“分享此旧版/重新生成/取消”，不把旧版当最新。系统分享取消回预览，本地文件保留；不能凭share sheet打开就说“已保存到Files”，需目标完成并独立打开核验。Mail/AirDrop等可用性由系统决定，无账号或目标不可用时仍可本地预览与Files路径，不自动发给任何人。

## F07 恢复、诊断、权限与隐私 · AC-UX-04、05、12

下次启动/前台触发importer；列表未入库不能把ready原件清理。S10显示待导入/失败/冲突，安全元信息包括本地短ID、来源、接收时间、目的地和错误类别，不默认展示私人原文/截图给普通日志。点某项才按需查看自己的原件。

1. 可重试：同UUID重试单项；一项坏包不阻健康包。成功后只减少对应待处理项，不把所有项清空。
2. 冲突：保留现有issue和新输入；显示“同一编号收到不同内容”，允许查看后另存新捕获/取消，不能自动覆盖。
3. 缺图/坏文件：说明哪些素材仍可读；用户重新选择安全副本需核对图片，不能自动用最新照片替代。没有副本就明确不可恢复，不造“恢复成功”。
4. 删除失败包：确认永久删除此未恢复包，原件可能仅此一份；默认取消。未确认不自动清理以腾空间。
5. 诊断导出：opt-in、先预览、安全字段默认不含原图/原文/音频/个人标识；用户明确选择内容才导出，不自动上传或发送；拒绝诊断不阻核心。
6. 权限受限：保留素材，解释当前受限的是哪个动作；打开设置为可选，回应用后重新检查实际状态。不把拒绝麦克风当整个应用不可用，不重复弹授权。语音停止时关闭可见录制状态，后台/来电打断时说明部分转写和后续操作。

## 关键英文 / 中文文案

实际系统动作名称必须真机核验；以下为App文案提案，可进入String Catalog。

| 场景 | English | 简体中文 |
| --- | --- | --- |
| 主张 | Capture bugs without breaking your flow. | 记录问题，继续测试。 |
| 本地隐私 | Screenshots and notes stay on this device. No account required. | 截图和笔记保存在本机，无需账号。 |
| 目的地 | New captures go to {session}. | 新捕获将保存到“{session}”。 |
| 路由时机 | The destination is set when QAClipbook receives the save request. | 目的地以QAClipbook接收到保存请求时为准。 |
| Quick | Saved to Quick Capture. Assign it to a session later. | 已保存到Quick Capture，可稍后分配会话。 |
| 待整理 | Saved. Waiting to appear in your session. | 已保存，等待整理到会话。 |
| 未提交 | Not saved. Keep your source image and try again. | 尚未保存，请保留原图后重试。 |
| 系统取消 | Dictation may have stopped the Shortcut before saving. Check your saved copy before importing. | 听写可能在保存前中止快捷指令。导入前请检查安全副本。 |
| 无安全副本 | We cannot confirm this screenshot was saved. Return to the test screen and capture it again. | 无法确认这张截图已保存。请回到测试页面重新截图。 |
| 空文 | Needs description | 待补充描述 |
| 严重度 | Unset | 未设置 |
| 语音限制 | Speech recognition is unavailable for this language or device state. Type a note or save the screenshot only. | 当前语言或设备状态下无法识别语音。可输入文字或只保存截图。 |
| 未保存 | Save changes before leaving? | 离开前保存更改吗？ |
| 三选项 | Save and Leave / Discard Changes / Keep Editing | 保存并离开／放弃修改／继续编辑 |
| 标注草稿 | Done. Save changes in Issue Details to keep these annotations. | 标注已加入编辑草稿，请在问题详情中保存更改。 |
| 切会话 | Pause {current} and start {next}? | 暂停“{current}”并开始“{next}”吗？ |
| 结束 | Finish this session? You can still edit and export its issues. | 结束此会话吗？结束后仍可编辑和导出问题。 |
| 目标删除且未提交 | The original session was deleted. This capture was not saved. Start a new capture in Quick Capture, or cancel. | 原会话已删除，此次捕获未保存。可新捕获到Quick Capture，或取消。 |
| 已提交素材随删除清除 | This capture was permanently deleted with its session. It will not be imported again. | 此捕获已随会话永久删除，不会再次导入。 |
| 同ID冲突 | This capture ID already has different content. Nothing was overwritten. | 此捕获编号已有不同内容，未覆盖原记录。 |
| 归档 | Archive keeps your captures. You can restore this project later. | 归档会保留捕获，可稍后恢复此项目。 |
| 永久删 | Permanently delete {count} issues and their local files? This cannot be undone. | 永久删除{count}个问题及其本地文件吗？此操作无法撤销。 |
| 副本范围 | Copies already saved or shared elsewhere are not removed. | 已另存或分享至其他位置的副本不会一同删除。 |
| 低空间 | Not enough storage to finish. Your originals and previous report are unchanged. | 存储空间不足，未能完成。原始素材和上一版报告保持不变。 |
| PDF更新 | This preview is out of date. Generate a new version before sharing? | 此预览有更新，分享前生成新版吗？ |
| 缺图 | {count} screenshots need repair. No issues have been skipped. | 有{count}张截图需要修复，未跳过任何问题。 |
| 报告语言 | Template: English. Issue text is kept in its original language unless you edit it. | 模板语言：英文。问题正文保留原语言，可手工编辑。 |
| 分享取消 | Report kept on this device. You can share it later. | 报告已保存在本机，可稍后分享。 |
| 诊断 | Review what is included before exporting diagnostics. | 导出诊断前，请先检查包含的内容。 |

占位符需本地化复数规则；中文不生拼英文复数。屏幕成功/错误反馈与VoiceOver播报一致；不能显示“已保存”同时底部仍报写入失败。以上copy未经过真实目标用户可用性访谈或英中运行时测试，均 **NOT RUN**。
