# SnapNarrate UX2 · 本轮执行

2026-10-22（Australia/Melbourne）。基线为用户选定Project First后的UX2，Git父提交 `a3bf5e0a71bf96e156c7ea8a2e3a788c6c7cb56a`，源码与证据由 [UX2清单](../ux/UX2-source-manifest.json) / [原生清单](SnapNarrate-v1-source-manifest.json)绑定。最终提交见PR #1。旧UX1 39项/截图/清单只对应a3bf5e0，不因同名共享文档变化而继承到本版。

## 逻辑与工具

- `node scripts/check-snapnarrate.mjs`：**42 PASS /0 FAIL**，[实际输出](runs/UX2-20261022/model-checks.txt)。由独立QA编写并重复核验同一模型；计数不累加复跑。覆盖8AC的有限串行内存行为，不是8AC完整实现均通过。
- `python3 scripts/validate-team.py`：PASS，[输出](runs/UX2-20261022/team-validation.txt)。
- `python3 -m unittest discover -s scripts/tests -v`：12 tests PASS，[输出](runs/UX2-20261022/team-tool-tests.txt)。末尾FAIL:stage=xcodebuild来自故意模拟失败退出码的工具用例，不是本轮UI构建失败。
- 独立逻辑/源码审查发现9项，修复与范围见 [review](../reviews/UX2-review.md)。模型不执行真实并发inbox/文件、OS或分享；静态编号与英文语法检查不证明可用性。
- SwiftUI generic静态编译及18离屏图 PASS，见 [原生报告](SnapNarrate-v1-report.md)。原生首次引导AppStorage仅源码/构建，重启行为NOT RUN。

## 可见浏览器走查

主会话实际在本机in-app browser点击可见控件/键盘和填写虚构文字，不调用隐藏模型状态或dispatch。地址 `http://127.0.0.1:8766/docs/ux/snapnarrate.html`；默认窗口与320×740 CSS viewport分别核查。样例随刷新清空；只有引导已读与本地计数使用localStorage，不发送数据。

| 检查路径 | 实际观察 | 证据 |
| --- | --- | --- |
| 首页/＋ | 品牌英文，当前＋内联历史；四tabs；两气泡及Saving to Checkout flow；开菜单首焦点到Screen recording | [01首页](runs/UX2-20261022/01-projects.png)、[02气泡](runs/UX2-20261022/02-capture-bubbles.png) |
| 键盘/关闭 | Tab在2气泡循环，Escape回＋；Projects按ArrowRight切Captures且选中；背景在AX不可操作 | 实际AX/焦点核对，不声明VoiceOver实机通过 |
| Captures All/filter/目标 | 默认6记录跨4项目；筛选Onboarding只1条，＋仍Saving to Checkout；Not now取消录制不新增 | [03全部](runs/UX2-20261022/03-captures-all.png)、[04目标](runs/UX2-20261022/04-filter-capture-target.png) |
| 截图样例/项目返回 | 选择虚构截图、填title/备注、保存，Checkout由3变4；Projects返回按钮回首页不循环 | 实际可见AX；无真实文件或语音 |
| 导出结束取消 | 生成4条快照，Cancel sharing提示unchanged；当前仍在 | [05取消](runs/UX2-20261022/05-cancel-share-keeps-project.png) |
| 结束/新轮/历史 | 选Finish and save后首页无current，历史可看；新轮即点即建默认日期名；最终修复后归档22Oct排首位并保留3原样例 | [06最终归档](runs/UX2-20261022/06-finished-inline-history.png)；早期4条走查后刷新重置，数量不混记 |
| 录制中Finish | 特定Stop and save/Keep recording，Keep回录制；Stop/save后才出现结束三选，Keep testing后主页仍当前4条 | [10保护](runs/UX2-20261022/10-active-recording-guard.png)；只是模拟录制 |
| 分享失败/unknown/过期 | 失败与未知都回快照不结束；可见review按钮模拟新增后，点Share被拒并提示fresh report，不开分享不归档 | [11过期](runs/UX2-20261022/11-outdated-report.png) |
| Reports All/filter | 默认Checkout与Onboarding两报告，筛选Onboarding只1；切Captures又默认All；最终修正1 capture英文单复数后重载复核 | [12跨项目报告](runs/UX2-20261022/12-reports-all.png)；旧截图保留前文案，最终AX为1 capture |
| 窄屏 | 320×740首页/菜单，4tabs及两模式可达，长菜单换行；页面可滚动 | [13首页](runs/UX2-20261022/13-projects-320.png)、[14气泡](runs/UX2-20261022/14-chooser-320.png) |

01–02在最终源码重新截图；03–05早于最后归档日期/重播冒泡计数修复；06–14对应修复后的相应路径，12的1 captures英文随后改为1 capture并实看最终AX。没有伪称所有截图出自同一最终hash，也不从未显示区域推断状态。最后恢复默认viewport、刷新样例、折叠review tools、留下干净Projects首页。错误日志本次采样为空，非全覆盖保证。

## 引导测量

两步可Next/Got it完成，每步Skip，Settings可重播。实际工具操作观察：

| 运行 | 实际点击/耗时 | 原始证据 |
| --- | --- | --- |
| 最终review重播→Next→Got it | 2 clicks /12.3s | [完成JSON](runs/UX2-20261022/tour-completed-metrics.json)、[计量截图](runs/UX2-20261022/09-tour-measurements.png) |
| 最终review重播→Skip | 1 click /0.5s | [跳过JSON](runs/UX2-20261022/tour-skipped-metrics.json) |
| 初始缺陷 | Skip错误计2次，因为启动Replay的click冒泡；已修复并复测 | [修前JSON](runs/UX2-20261022/tour-skipped-metrics-initial-bubbling-bug.json)，不当作最终结果 |

[第一步](runs/UX2-20261022/07-tour-step1.png)、[第二步](runs/UX2-20261022/08-tour-step2.png)已查看，高亮目标、背景AX隔离及进度存在。上述是团队自动化交互，**含工具与生成延迟，不是真人阅读时间、用户耐心研究或8–12秒预算达成证明**。模型中人为给10秒只检查算术，不是测得数据。真人四任务与易用度仍NOT RUN；不为凑时间添加强制等待。

## 状态与交付

设计源/模型与所列浏览器路径有限PASS；首页方向已由用户选定，新完整流程待用户本人走查与明确批准。真实录屏/听写/授权/后台、原图原文落盘、PDF及原视频分享、系统share completion、持久化重启、50次捕获、性能、原生无障碍、M0一次＋10次和录屏真机gate均 **NOT RUN**。本轮未启动模拟器。

本地交付ZIP的CRC和两份清单逐文件SHA-256均PASS；打包脚本实际重读ZIP内容逐项校验后交付。GitHub仅上传源文件/图/测试文档，不包含根M0工作区、缓存、签名或用户真实素材；不合并/发布。
