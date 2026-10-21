# UX1 本轮执行记录

2026-10-21（Australia/Melbourne）。基线为 UX1 / UI v3，上传前 Git base `64e2c852165626d646c73595145ac37e332c6c7d`，本轮修改由 [UX1指纹](../ux/UX1-source-manifest.json) 和 [UI指纹](QAClipbook-v3-source-manifest.json) 绑定；最终 Git 提交见 PR #1。旧 UX0 26 项/8组结果不转移。

## 模型与工具

- `node scripts/check-ux-prototype.mjs`：**39 passed / 0 failed**；[原始输出](runs/UX1-20261021/model-checks.txt)。第39项含内联 JS 语法/静态标记，不是一次浏览器测试。
- 独立 reviewer 对同一模型另外运行8项边界断言，8通过；范围和来源见 [独立报告](../reviews/UX1-review.md)。重复执行不累加为更多独立用例。
- `python3 scripts/validate-team.py`：PASS，[输出](runs/UX1-20261021/team-validation.txt)。
- `python3 -m unittest discover -s scripts/tests -v`：12 tests PASS，[输出](runs/UX1-20261021/team-tool-tests.txt)。初跑1失败：Linux缺destination测试读取了忽略的本机配置，实际已有精确destination。为该用例显式置空 cfg 后原断言保持不变；没有移除检查、改生产脚本或启动模拟器。输出末尾 FAIL: stage=xcodebuild 来自故意模拟65退出码的用例，不是本轮UI编译失败。工具测试不能证明 App 正确。
- [UI构建摘录](runs/UX1-20261021/ui-build-summary.txt) 绑定本地完整日志 hash；UI generic 静态编译及 macOS 离屏19图 PASS，详见 [v3报告](QAClipbook-v3-report.md)。

## 可见浏览器操作

主会话通过本地 in-app browser 打开 `http://127.0.0.1:8765/docs/ux/prototype.html`，只点击可见控件/输入虚构文字，没有用隐藏状态或 dispatch 完成流程。默认桌面窗口及393×852 CSS viewport分别检查；这是浏览器，不是iPhone。

| 路径 | 实际结果 | 证据 |
| --- | --- | --- |
| 无当前 → 添加截图 → 未选择即取消 | 仍无当前，不创建空测试 | AX观察；此首轮无截图，后续仅修改无关文案/CSS |
| 显式开始 → 添加 → 取消 → 首页结束 → 继续 | 唯一测试1，0问题；首页直接打开3选，继续保持 | [01首页](runs/UX1-20261021/01-home-after-cancel.png) |
| 选样例 → 填描述 → 保存 → 结束存历史 → 查看历史 | 首页回空态，历史测试1保留同描述/问题；无重新激活入口 | [02三选](runs/UX1-20261021/02-finish-options.png)、[03历史](runs/UX1-20261021/03-history-retained.png) |
| 开始测试2 → 保存不同描述 → 导出并结束 → 生成 → 分享取消 | 当前仍测试2/1问题，本轮报告1仍在；不归档 | [04取消](runs/UX1-20261021/04-cancel-keeps-current.png) |
| 首页普通导出 → 生成v2 → 模拟分享完成 | 回报告预览，提示当前状态不变，未结束 | 可见AX观察；最后一次copy仅改普通分享说明，行为未改 |
| 导出并结束 → 模拟分享失败 | 返回报告v1，提示失败、当前未改变，有重试/返回首页出口 | [05失败](runs/UX1-20261021/05-share-failure.png) |
| 报告v1 → Lab可见按钮新增问题 | 显示旧版本说明，分享并结束禁用；返回首页2问题，未结束 | [06过期](runs/UX1-20261021/06-stale-export-keeps-current.png)；没有强行点击禁用按钮 |
| 继续添加到6问题 → 393×852 → 键盘定位列表底部 | 页面滚到后部，sticky添加/结束仍可见 | [07窄屏列表](runs/UX1-20261021/07-narrow-list-actions.png) |
| 修复辅助导航宽度后重载，重走开始/取消/存历史/测试2/分享取消 | 历史/设置与返回首页横排清楚，393×852首屏主次操作可见 | [08窄屏首页](runs/UX1-20261021/08-narrow-home.png)；浏览器错误日志返回空列表（仅本次采样） |

05–07 在最后一次仅辅助导航 `flex:0 0 auto;white-space:nowrap` 修正前采集；该修改没有变更故障/快照/sticky逻辑，01–04与08在修正后重拍。前一版截图按钮竖排已作废，未当作最终视觉批准。描述输入保存按钮未同步的问题也已修复，实际输入后 AX 显示“保存截图与描述”，textarea焦点保持。最后恢复默认viewport、重载并显式开始一轮空测试，留下 [可体验首页](runs/UX1-20261021/browser-ready-for-review.png)，Lab折叠。

## 明确限制与准入

模型仅单pending、串行内存；字符串截图/模拟分享不证明真实文件、durable inbox、进程并发和重启正确。SwiftUI设计与HTML不共享生产存储，原型的完整报告版本也尚未由SwiftUI demo实现。未执行暗色浏览器/完整键盘循环或真实辅助功能任务；浅深离屏不能替代。

正式实现 [40用例](UX1-test-cases.csv) 全 **NOT RUN**，11AC只是已映射，未填假证据。真实 iPhone/签名、Shortcuts、听写取消、PDF/分享、VoiceOver/Dynamic Type、中文、50次捕获/50问题报告、恢复/性能和M0一次＋10次均 **NOT RUN**。本轮未启动模拟器。

G1与G2仅按独立报告的有限范围通过；新版 [4本人任务](UX1-user-tasks.md) NOT RUN，G3待用户复测及明确批准，G4未满足。不以模型通过宣称“体验优秀”，不自动进入M1/M2、不合并或发布。

交付包验证：`QAClipbook_UI_iOS27_v3.zip` CRC 与两份清单覆盖的每个文件 SHA-256 均 PASS；该 ZIP 为本地派生包，GitHub PR 保存源文件与预览，不上传忽略的 ZIP。
