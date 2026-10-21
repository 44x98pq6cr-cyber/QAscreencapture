# UX1 独立逻辑与测试审查

日期：2026-10-21（Australia/Melbourne）。角色：spec_critic＋test_engineer；审查者不改产品源码、不构建、不操作浏览器/模拟器、不处理 Git。基线为用户两轮明确决定及当前 [UX.md](../UX.md)、[流程](../ux/flows.md)、[决策](../ux/decisions.md)、[修订依据](../ux/revision-02.md)。

## 当前结论

- **G1：PASS，仅限已审阅的 UX1 规格逻辑与风险边界。** 单一 current、首页结束、结束保历史、导出取消/失败不结束及历史隔离均有可测契约；未发现仍未解决的 S0/S1 规格问题。
- **G2：PASS，仅限所列模型、浏览器任务和离屏图。** 本审查实际重跑当前模型 39 项，全部通过；另独立执行 8 项定点边界断言全部通过。主会话执行浏览器路径，本 reviewer 只读复核其状态记录、源码及截图；没有自行操作浏览器。最终离屏图按钮边界及固定结束动作清楚。它们不能批准真实并发、持久化、系统分享、原图、PDF 或 iPhone 无障碍。
- **G3：待用户新版复测与明确批准。** 用户对旧 UX0 已给出真实负面反馈，状态为 NEEDS CHANGES；两轮需求选择不等同新版任务通过。新版 4 个用户任务尚 NOT RUN。
- **M0 真机 gate：NOT RUN；G4 正式开发准入未满足。** 本轮仅改设计、原型与验收材料，不批准完整 M1/M2 开发或发布。

这是有限层面的审查结论，不是“体验优秀”或全部 AC 已通过的声明。旧 UX0 的 26 模型、8 组浏览器、72 用例与 `64e2c85` 通过记录不继承。

## 实际执行与来源

工作目录为仓库根。`node scripts/check-ux-prototype.mjs`：**39 passed, 0 failed**，实际执行新版同一 `prototype-model.mjs`，并验证 HTML 内联脚本语法；其中第 39 项是静态语法/标记检查，不是浏览器交互。

本次审查模型源 SHA-256：

| 文件 | SHA-256 |
| --- | --- |
| `docs/ux/prototype-model.mjs` | `dd496d8edc29d2b477a8a7447789d6d00f1a824e514ec49e757b08f27e01e3f7` |
| `docs/ux/prototype.html` | `f8e7a1b675fa95c460d3ffcf0c1261c2823dfe48ef4e14d7cd84aa7bd4f85898` |
| `scripts/check-ux-prototype.mjs` | `7e83de5a957ead9a43c30bcd7212404f82fa45a91db20c579e0982d35c08b89d` |

独立 `node --input-type=module` 定点断言，直接 import 同一模型，**8 passed / 0 failed**：

| 编号 | 断言结果 | 范围限制 |
| --- | --- | --- |
| Q1 | 无 current 选图后明确放弃仍无 current/测试/输入 | 内存放弃流程，不证明设备临时文件清理 |
| Q2 | 已归档 UUID 在无 current 重投不新建测试、不重复问题 | 顺序重投，不证明跨进程幂等 |
| Q3 | 分享没有 completion 而返回首页，current/报告快照保持 | 用无回调模拟 unknown；非系统分享结果核验 |
| Q4 | 分享期间新增未 commit 输入，completion 不结束 | 手工设置分享屏以模拟在途事件；非并发 inbox |
| Q5 | 编辑历史只增加历史版本，current ID/版本不变 | 内存对象隔离 |
| Q6 | 普通导出分享成功仍保留 current | 模型完成事件，非真实文件 |
| Q7 | 打开结束选择后增加 pending，再选存历史仍不归档 | 串行最终校验 |
| Q8 | 将新请求目标注入旧归档轮后保存，不写旧历史或新 current | 定点旧绑定注入，非真实晚到请求复现 |

39 项覆盖唯一 current/开始防覆盖、无当前取消及首次失败不造空轮、首页取消后结束、三选/归档保留、导出取消失败、快照新增/编辑失效、pending 阻结束、UUID 幂等冲突、历史重投/编辑隔离、原件派生编辑和独立删除。最终冻结后（保存按钮文案同步、首页 sticky 动作、测试 1/2 默认样例名）重新执行 39 项与独立 8 项，结果不变；计数没有把复跑相加。QA 未将这些模型结果填入正式实现矩阵。

### 浏览器记录与截图复核

浏览器由主会话在本机原型操作，数据仅在内存。下列是主会话实际状态记录和本 reviewer 只读复核的范围，不能据截图推断未显示的数据。

| 路径与实际结果 | 对应证据 |
| --- | --- |
| 显式开始→取消截图回首页→可直接打开结束三选；继续保持当前 | `docs/qa/runs/UX1-20261021/01-home-after-cancel.png`、`02-finish-options.png` |
| 保存一条→结束存历史→历史测试 1 保留问题/原话；开始测试 2 不覆盖 | `03-history-retained.png`；原话/归属状态由主会话核对，图中可见历史问题 |
| 导出并结束→取消分享回首页，测试 2 仍 1 问题、报告 v1 保留；普通导出模拟完成不结束 | `04-cancel-keeps-current.png`；普通导出完成状态由主会话核对 |
| 分享失败返回 preview v1，显示状态未改变；Lab 新增后旧报告“分享并结束”禁用，返回首页仍当前 2 问题 | `05-share-failure.png`、`06-stale-export-keeps-current.png`；06 截图停在页下部，禁用/数量来自主会话实际状态核对，不由截图单独证明 |
| 393×852 窄屏，历史/设置横排；6 问题长列表滚到下部仍显示添加/结束 sticky 操作 | `08-narrow-home.png`、`07-narrow-list-actions.png`；reviewer 独立查看两图 |

**版本边界：01–04 和 08 在最终导航宽度修复后重拍；05–07 在该最后 CSS 修改前截取。** 最后差异仅 `.tabs.auxiliary button` 的 `flex` 与 `white-space`，未修改行为模型、分享/版本判断或 sticky 操作区；最终 39 项又实际重跑。05–07 保留为其当时源的限定行为证据，不伪称全部截图来自最终 HTML hash；后续变更仍需重跑受影响路径。

## 本轮发现与关闭

| ID / 严重度 | 触发与影响 | 修复及独立复核 | 状态 |
| --- | --- | --- | --- |
| UX1-R01 / S1 | 原型当前首页没有普通导出/报告入口；只能从结束导出，取消后也不能从首页重新打开已有报告。违反 AC-UX1-04/09。 | 作者新增首页明确“导出报告”（finish=false）和折叠本轮报告版本。独立重读 HTML；39 项中的新 37/38 项实跑，普通分享不结束且当前/历史报告隔离。 | CLOSED（模型/源码层；浏览器待单独证据） |
| UX1-R02 / S2 | SwiftUI 设计空态没有显式开始、当前首页没有普通导出，与 F01 不一致。 | `BNHomeScreen` 已加入 Start test 与 Export report；开始由 store guard，普通导出入口有保持当前说明。 | CLOSED（源码层；运行时 NOT RUN） |
| UX1-R03 / S1 | SwiftUI 首页结束最初仅在 ScrollView 上部，长列表后滚动不可直接访问，与 AC-UX1-02/10 固定操作区契约不一致。 | 主会话改为 `.safeAreaInset(edge: .bottom)`，同一区域提供 Add screenshot/Finish test；空态提供 Start/Add。独立源码复核。 | CLOSED（源码层；离屏/运行时见各自证据） |
| UX1-R04 / S2 | 首轮 v3 离屏图的 History/Settings/Export report 和历史卡片显示禁用灰色，与源码近黑边框不符，可能误导用户认为按钮仍不可辨。 | `DesignCanvas` 已增加 NavigationStack。独立重新查看最终 `QAClipbook-v3-light.png`、`home-compact.png`、`home-finished-light.png`，次按钮及历史卡片恢复近黑边框/文字；固定结束及无当前开始操作均可见。 | CLOSED（离屏图层；不证明 iOS 运行时） |
| UX1-R05 / S2 | 浏览器截图中“历史／设置”和“返回首页”被挤成逐字竖排，妨碍次按钮扫描，影响 AC-UX1-10。 | 已改 `flex:0 0 auto;white-space:nowrap`。主会话重载复测、重拍 01–04/08；reviewer 独立看最终 08，历史/设置正常横排，源码同样保护返回首页不换行。 | CLOSED（浏览器布局；旧 05–07 不用来证明最终导航宽度） |

没有把“作者说修好了”作为完整复测。上述源码/离屏/浏览器层关闭不等同 iPhone 任务完成。另已只读核对 `DesignPreview/.verify/ui-v3/build.log` 的 `BUILD SUCCEEDED`，由主会话执行的静态编译通过；存在无 AppIntents 依赖的 metadata extraction 提示，未宣称整个日志零 warning。

## 明确尚未证明的行为

| 未知/限制 | 后续验证 |
| --- | --- |
| 模型仅一个 pending capture，不能执行两个同时接收；没有 durable ready/importer 分层 | 未来原生屏障式竞态：两路首存/显式开始、已 commit 未入库归档、接收/归档顺序、进程终止重启。NOT RUN。 |
| 模型截图是字符串、转写是内存字段，保存没有真实磁盘 | M0 原件 hash、一次＋10 次跨 App；M1 50 次可靠性及坏包恢复。NOT RUN。 |
| 系统听写取消可能跳过 Intent，空文模型不能证明保图 | 真机逐路径核验安全副本及无副本出口，不假成功。NOT RUN。 |
| PDF 与分享为模拟，unknown 用没有回调表达 | 真 PDF 50 问题中英分页、Files 独立重开、各分享目标完成/取消/失败/unknown。NOT RUN。 |
| 原型首页 sticky 在 6 问题/窄屏路径可见，不代表所有字号与设备 | 浏览器限定路径见 07/08；SwiftUI 固定操作区已有源码设计，原生大字/键盘/50 行可达仍 NOT RUN。 |
| 历史默认审阅后显式编辑、完整标注/删除/恢复管理及报告语言未完整模拟 | 原型只覆盖其明示范围，按正式实现用例执行；不能以演示的编辑控件代替实现。NOT RUN。 |
| CSS 边框、44px 和焦点样式不证明按钮可发现性/44pt/Dynamic Type/VoiceOver | 用户新版 U1–U4 与 iPhone 无障碍任务。NOT RUN。 |

## 新版测试资料核对

[40 条矩阵](../qa/UX1-test-cases.csv) 覆盖 **AC-UX1-01…11 全部 11 项**，每条状态 **NOT RUN**、证据为空。已用 CSV 解析核对数量、AC 集合、状态与空证据，检查通过仅表示矩阵格式完整，不是 40 条业务测试通过。

[测试计划](../qa/UX1-test-plan.md) 保留真实语音/原件、50 次捕获、50 问题 PDF、权限、无障碍、恢复和隐私；没有强留旧多项目/切活动会话任务。[4 个用户任务](../qa/UX1-user-tasks.md) 聚焦首页结束可发现性、结束保历史、新轮历史不变和导出取消后继续，不诱导按钮路径；用户本人先测，未虚构参与者、耗时或评分。

主会话需在交付时绑定最终源码清单和实际浏览器/静态编译证据；若源码再改，重开受影响项。用户新版复测及明确批准之前，不将 G3 标 PASS；M0 真机门槛始终独立。

验证工具的 12 项 Python 测试由主会话执行；本 reviewer 只读核对 `runs/UX1-20261021/team-tool-tests.txt` 的 `Ran 12 tests … OK`。其中模拟 Linux blocker 案例最初受到本机忽略配置 `ios.local.toml` 的 destination 影响，主会话在该案例显式传空 destination 后重跑通过；没有修改生产脚本或放松断言。日志结尾的模拟 `FAIL: stage=xcodebuild` 属于故障保留测试预期输出，不是 UX/iOS 构建结果。此 12 项只证明验证工具，不加到 UX 39 项或正式 40 条通过数中。
